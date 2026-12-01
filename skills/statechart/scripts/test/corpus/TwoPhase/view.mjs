// 将此测试模型的原始状态映射为图表使用的状态名称。

export const state = (v) => ({ Manager: v.tmState, r1: v.rmState.r1, r2: v.rmState.r2 });
