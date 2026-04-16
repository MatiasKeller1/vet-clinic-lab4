class Vet < ApplicationRecord
  has_many :appointments, dependent: :destroy
end