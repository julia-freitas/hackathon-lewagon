class Forecast < ApplicationRecord
  LEVELS = %w[verde amarelo laranja vermelho].freeze

  belongs_to :neighborhood

  validates :date, presence: true, uniqueness: { scope: :neighborhood_id }
  validates :level, inclusion: { in: LEVELS }

  # Cenário 1.4: mostra quando a previsão foi buscada pela última vez
  def updated_label
    return "" if fetched_at.nil?

    fetched_at.to_date == Date.current ? "atualizada às #{I18n.l(fetched_at, format: '%H:%M')}" : "atualizada em #{I18n.l(fetched_at, format: '%d/%m às %H:%M')}"
  end
end
