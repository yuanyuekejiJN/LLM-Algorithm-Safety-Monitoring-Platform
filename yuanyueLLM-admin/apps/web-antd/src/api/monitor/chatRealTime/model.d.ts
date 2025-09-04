export interface ChatRealTime {
  id: number;
  user_id: number;
  model: string;
  status: string;
  session_count: number;
  message_count: number;
  user_triggers_count: number;
  model_triggers_count: number;
  user_last_login: string;
  create_time: string;
  update_time: string;
  remark: string;
}
