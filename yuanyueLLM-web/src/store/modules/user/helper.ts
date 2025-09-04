import { ss } from '@/utils/storage'

const LOCAL_NAME = 'userStorage'

export interface UserInfo {
  avatar: string
  name: string
  userBalance: number
  userGrade: string,
  userName: string
}

export interface UserState {
  userInfo: UserInfo
}

export function defaultSetting(): UserState {
  return {
    userInfo: {
      avatar: 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/44018c14bc7141e78e0e33a4cfb7edeb.png',
      name: '小元',
      userBalance: 0,
      userGrade: '0'
    },
  }
}

export function getLocalState(): UserState {
  const localSetting: UserState | undefined = ss.get(LOCAL_NAME)
  return { ...defaultSetting(), ...localSetting }
}

export function setLocalState(setting: UserState): void {
  ss.set(LOCAL_NAME, setting)
}

