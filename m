{
  "name": "Seguimiento Obras Metalúrgica",
  "nodes": [
    {
      "parameters": {
        "event": "updatedTask"
      },
      "id": "1",
      "name": "ClickUp Trigger",
      "type": "n8n-nodes-base.clickUpTrigger",
      "typeVersion": 1,
      "position": [250, 300],
      "credentials": {
        "clickUpApi": "ClickUp Account"
      }
    },
    {
      "parameters": {
        "propertyName": "status"
      },
      "id": "2",
      "name": "Switch Fases",
      "type": "n8n-nodes-base.switch",
      "typeVersion": 1,
      "position": [500, 300]
    },
    {
      "parameters": {
        "fromEmail": "noreply@tuservidor.com",
        "toEmail": "comercial@tuservidor.com",
        "subject": "Obra pasó a fase Comercial",
        "text": "La obra {{$json[\"name\"]}} está en fase COMERCIAL."
      },
      "id": "3",
      "name": "Email Comercial",
      "type": "n8n-nodes-base.emailSend",
      "typeVersion": 1,
      "position": [750, 100],
      "credentials": {
        "smtp": "SMTP Account"
      }
    },
    {
      "parameters": {
        "fromEmail": "noreply@tuservidor.com",
        "toEmail": "calculo@tuservidor.com",
        "subject": "Obra pasó a fase Cálculo",
        "text": "La obra {{$json[\"name\"]}} está en fase CÁLCULO. Revisar dimensionamiento Cype 3D."
      },
      "id": "4",
      "name": "Email Cálculo",
      "type": "n8n-nodes-base.emailSend",
      "typeVersion": 1,
      "position": [750, 200],
      "credentials": {
        "smtp": "SMTP Account"
      }
    },
    {
      "parameters": {
        "fromEmail": "noreply@tuservidor.com",
        "toEmail": "ingenieria@tuservidor.com",
        "subject": "Obra pasó a fase Ingeniería",
        "text": "La obra {{$json[\"name\"]}} está en fase INGENIERÍA. Revisar planos Tekla Structures."
      },
      "id": "5",
      "name": "Email Ingeniería",
      "type": "n8n-nodes-base.emailSend",
      "typeVersion": 1,
      "position": [750, 300],
      "credentials": {
        "smtp": "SMTP Account"
      }
    },
    {
      "parameters": {
        "fromEmail": "noreply@tuservidor.com",
        "toEmail": "fabricacion@tuservidor.com",
        "subject": "Obra pasó a fase Fabricación",
        "text": "La obra {{$json[\"name\"]}} está en fase FABRICACIÓN. Preparar producción."
      },
      "id": "6",
      "name": "Email Fabricación",
      "type": "n8n-nodes-base.emailSend",
      "typeVersion": 1,
      "position": [750, 400],
      "credentials": {
        "smtp": "SMTP Account"
      }
    },
    {
      "parameters": {
        "fromEmail": "noreply@tuservidor.com",
        "toEmail": "montaje@tuservidor.com",
        "subject": "Obra pasó a fase Montaje",
        "text": "La obra {{$json[\"name\"]}} está en fase MONTAJE. Coordinar logística y montaje."
      },
      "id": "7",
      "name": "Email Montaje",
      "type": "n8n-nodes-base.emailSend",
      "typeVersion": 1,
      "position": [750, 500],
      "credentials": {
        "smtp": "SMTP Account"
      }
    },
    {
      "parameters": {
        "fromEmail": "noreply@tuservidor.com",
        "toEmail": "postventa@tuservidor.com",
        "subject": "Obra pasó a fase Postventa",
        "text": "La obra {{$json[\"name\"]}} está en fase POSTVENTA. Dar seguimiento al cliente."
      },
      "id": "8",
      "name": "Email Postventa",
      "type": "n8n-nodes-base.emailSend",
      "typeVersion": 1,
      "position": [750, 600],
      "credentials": {
        "smtp": "SMTP Account"
      }
    }
  ],
  "connections": {
    "ClickUp Trigger": {
      "main": [
        [
          {
            "node": "Switch Fases",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Switch Fases": {
      "main": [
        [
          {
            "node": "Email Comercial",
            "type": "main",
            "index": 0
          },
          {
            "node": "Email Cálculo",
            "type": "main",
            "index": 1
          },
          {
            "node": "Email Ingeniería",
            "type": "main",
            "index": 2
          },
          {
            "node": "Email Fabricación",
            "type": "main",
            "index": 3
          },
          {
            "node": "Email Montaje",
            "type": "main",
            "index": 4
          },
          {
            "node": "Email Postventa",
            "type": "main",
            "index": 5
          }
        ]
      ]
    }
  }
}
