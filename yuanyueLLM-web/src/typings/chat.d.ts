declare namespace Chat {

	interface Chat {
		dateTime: string
		text: string
		inversion?: boolean
		error?: boolean
		loading?: boolean
		conversationOptions?: ConversationRequest | null
		requestOptions: { prompt: string; options?: ConversationRequest | null }
		model?:string //模型
		mjID?:string //MJ的ID
		opt?:{
			progress?:string,seed?:number, imageUrl?:string
			, status?:string, images?:string[]
			,promptEn?:string,buttons?:any[]
			,action?:string
			,duration?:number
			,lkey?:string
		} //
		uuid?:number
		index?:number
		myid?:string //唯一随机
		logo?:string
		
		//progress?:string
	}

	interface History {
		title: string
		isEdit: boolean
		uuid: number
		conversationId?: number  // 新增：对应后端chat_session的conversationId (Long类型)
	}

	interface ChatState {
		active: number | null
		usingContext: boolean;
		history: History[]
		chat: { uuid: number; data: Chat[] }[]
	}

	interface ConversationRequest {
		conversationId?: string
		parentMessageId?: string
	}

	interface ConversationResponse {
		conversationId: string
		detail: {
			choices: { finish_reason: string; index: number; logprobs: any; text: string }[]
			created: number
			id: string
			model: string
			object: string
			usage: { completion_tokens: number; prompt_tokens: number; total_tokens: number }
		}
		id: string
		parentMessageId: string
		role: string
		text: string
	}
}
