export interface ChatSensitive {
  id: number;
  userId: number | string;
  model: string;
  triggerSource: string;
  sensitiveContent: string;
  interception: string;
  triggersCount: number;
  lastTriggersTime: string;
  createTime: string;
  updateTime: string;
  remark: string;
}
