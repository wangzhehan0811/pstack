// 将此测试模型的原始状态映射为图表使用的状态名称。

export const state = (v) => ({ Playback: v.playback, Volume: v.volume });
export const step = (action) =>
  action.replace(/(?<=[a-z])(?=[A-Z0-9])|(?<=[A-Z])(?=[A-Z][a-z])/g, " ").toLowerCase();
