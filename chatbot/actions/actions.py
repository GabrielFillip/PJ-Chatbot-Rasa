from typing import Any, Text, Dict, List
from rasa_sdk import Action, Tracker
from rasa_sdk.executor import CollectingDispatcher
from rasa_sdk.events import SlotSet

PRECOS = {
    "corte de cabelo": 35,
    "corte":           35,
    "barba":           25,
    "corte e barba":   55,
    "corte + barba":   55,
    "degrade":         40,
    "degradê":         40,
    "degrade e barba": 60,
    "degradê e barba": 60,
    "hidratacao":      30,
    "hidratação":      30,
}

class ActionSalvarNome(Action):
    def name(self) -> Text:
        return "action_salvar_nome"

    def run(self, dispatcher, tracker, domain):
        nome = tracker.latest_message.get("text", "").strip()
        if nome:
            return [SlotSet("nome_cliente", nome)]
        dispatcher.utter_message(text="Qual o seu nome para o agendamento?")
        return []


class ActionResumoAgendamento(Action):
    def name(self) -> Text:
        return "action_resumo_agendamento"

    def run(
        self,
        dispatcher: CollectingDispatcher,
        tracker: Tracker,
        domain: Dict[Text, Any],
    ) -> List[Dict[Text, Any]]:

        servico      = tracker.get_slot("servico")
        dia          = tracker.get_slot("dia")
        horario      = tracker.get_slot("horario")
        nome_cliente = tracker.get_slot("nome_cliente")

        if not servico:
            dispatcher.utter_message(text="Qual serviço você deseja? Corte, barba, degradê...")
            return []
        if not nome_cliente:
            dispatcher.utter_message(text="Qual o seu nome para o agendamento?")
            return []
        if not dia:
            dispatcher.utter_message(text="Qual dia você prefere?")
            return []
        if not horario:
            dispatcher.utter_message(text="Qual horário fica melhor?")
            return []

        preco = PRECOS.get(servico.lower())
        preco_str = f"R$ {preco},00" if preco else "a consultar"

        msg = (
            f"Resumo do Agendamento\n\n"
            f"Cliente: {nome_cliente.capitalize()}\n"
            f"Servico: {servico.capitalize()}\n"
            f"Dia: {dia.capitalize()}\n"
            f"Horario: {horario}\n"
            f"Valor: {preco_str}\n\n"
            f"Confirma o agendamento?"
        )

        dispatcher.utter_message(text=msg)
        return []
