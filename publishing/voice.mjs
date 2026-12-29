// The cast has one drawing per performer. Add the same optional speech circuit
// at publication time. Its IDs are stable and local to each Stage.
export function withVoice(source, gesture, gain = 1.6) {
  const scene = structuredClone(source)
  const port = scene.ports.find(p => p.direction === 'input' && p.label === gesture)
  const control = scene.patches.find(p => p.id === port?.socket.id)
  if (control?.kind !== 'Number' || port.socket.name !== 'Value' || port.signal !== 'number' ||
      !Number.isFinite(gain) || gain <= 0 || gain > 5 ||
      scene.ports.some(p => ['Voice', 'Sensitivity', 'Through'].includes(p.label))) {
    throw new Error('Expected a manual Number for speech gesture ' + gesture)
  }

  const follower = '210E8FA8-9714-480F-9C19-8FC3C41CCF77'
  const delay = 'CA17256F-83D9-48D1-8983-4E0595C7F676'
  const gate = 'EDA7D638-181B-4F99-814B-810FCF67A60C'
  const ease = '82170EC7-EF84-40C5-821E-0304B04BCF74'
  const pose = 'BC7BE968-B091-4F86-99B1-29A67DCB643F'
  const existing = scene.links.filter(l => l.source.id === control.id && l.source.name === 'Value')
  if (!existing.length) throw new Error('Unused voice gesture ' + gesture)
  for (const wire of existing) wire.source.id = pose

  function node(id, kind, title, x, y, numbers, text) {
    if (scene.patches.some(p => p.id === id)) throw new Error('Voice node collision')
    scene.patches.push({ id, kind, title, position: [x * 370, y * 440], numbers, colors: {}, ...(text && { text }) })
  }
  function link(id, target, name) {
    scene.links.push({ source: { id, name: 'Value' }, target: { id: target, name } })
  }
  node(follower, 'Audio Follower', 'Voice level', -3, 0, { Gain: gain, Threshold: 0.025, Release: 0.04 })
  node(delay, 'Smooth', 'Recent voice', -3, 1, { Seconds: 0.078 })
  node(gate, 'Expression', 'Syllable', -2, 0, {}, 'smoothstep(.135,.785,voice*1.52-lag*.74)')
  node(ease, 'Smooth', 'Settle', -2, 1, { Seconds: 0.032 })
  node(pose, 'Expression', gesture + ' with voice', -1, 0, {}, 'max(hand,speech)')
  link(follower, delay, 'Value')
  link(follower, gate, 'voice')
  link(delay, gate, 'lag')
  link(gate, ease, 'Value')
  link(ease, pose, 'speech')
  link(control.id, pose, 'hand')
  const socket = name => ({ id: follower, name })
  scene.ports.push(
    { id: 'FA543536-8D5D-4EF4-A144-E6D4C00ACAAC', label: 'Voice', direction: 'input', signal: 'audio', socket: socket('Audio') },
    { id: 'F8A3498F-0EDD-4C88-8E97-2D85A5E78D4E', label: 'Sensitivity', direction: 'input', signal: 'number', socket: socket('Gain') },
    { id: 'C1B31E92-8694-4D98-A614-5D97CC927E64', label: 'Through', direction: 'output', signal: 'audio', socket: socket('Audio') },
  )
  return scene
}
