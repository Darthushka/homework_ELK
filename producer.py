import pika

credentials = pika.PlainCredentials('admin', 'admin123')
parameters = pika.ConnectionParameters(host='192.168.56.10',
                                       port=5672,
                                       credentials=credentials)

connection = pika.BlockingConnection(parameters)
channel = connection.channel()

channel.queue_declare(queue='hello', durable=True, arguments={'x-queue-type': 'quorum'})

channel.basic_publish(exchange='',
                      routing_key='hello',
                      body='Hello World!')
print(" [x] Sent 'Hello World!'")

connection.close()
