export interface UserInfo {
  id: number
  name: string
  age: number
  avatar: Resource
  email?: string  //加？表示可选字段
  bio?: string
  active: boolean
}