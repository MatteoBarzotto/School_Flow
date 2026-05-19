class PaymentsController < ApplicationController
  def update
    payment = current_school.payments.find(params[:id])

    if params.dig(:payment, :status) == "paid"
      payment.mark_paid!(payment_method: params.dig(:payment, :payment_method).presence || "transfer")
    else
      payment.update!(payment_params)
    end

    redirect_back fallback_location: payment.enrollment.course, notice: "Płatność została zaktualizowana."
  rescue ActiveRecord::RecordInvalid => error
    redirect_back fallback_location: root_path, alert: error.record.errors.full_messages.to_sentence
  end

  private

  def payment_params
    params.require(:payment).permit(:status, :due_on, :paid_on, :payment_method)
  end
end
