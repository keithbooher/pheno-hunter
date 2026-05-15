class EnvironmentLog < ApplicationRecord
  belongs_to :grow

  before_save :compute_vpd

  private

  def compute_vpd
    return unless temp_day.present? && rh_day.present?
    # Magnus formula: saturation VP at leaf temp (assume ~2°C below air temp)
    leaf_temp_c = (temp_day.to_f - 32) * 5.0 / 9 - 2
    svp = 0.6108 * Math::E**(17.27 * leaf_temp_c / (leaf_temp_c + 237.3))
    self.vpd = (svp * (1 - rh_day.to_f / 100)).round(2)
  end
end
