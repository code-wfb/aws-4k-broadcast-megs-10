import json
import boto3

bedrock = boto3.client('bedrock-runtime', region_name='us-east-1')

def lambda_handler(event, context):
    records = event.get('Records', [])
    for record in records:
        sns_message = json.loads(record.get('Sns', {}).get('Message', '{}'))
        alarm_name = sns_message.get('AlarmName', 'Alarme Desconhecido')
        reason = sns_message.get('NewStateReason', 'Sem detalhes informados')
        
        prompt = f"""
        Você é um Engenheiro SRE de Broadcast na AWS MEGS.
        Analise o alarme vindo do pipeline de vídeo 4K:
        Alarme: {alarm_name}
        Motivo: {reason}
        
        Forneça:
        1. Causa provável (ex: Perda de pacotes SRT, buffer underrun).
        2. Ação corretiva técnica imediata.
        """
        
        payload = {
            "anthropic_version": "bedrock-2023-05-31",
            "max_tokens": 300,
            "messages": [{"role": "user", "content": prompt}]
        }
        
        response = bedrock.invoke_model(
            modelId="anthropic.claude-3-haiku-20240307-v1:0",
            body=json.dumps(payload)
        )
        
        result = json.loads(response['body'].read())
        print(f"--- [AIOPS DIAGNOSTIC: {alarm_name}] ---")
        print(result['content'][0]['text'])

    return {"statusCode": 200, "body": "AIOps Processed Successfully"}