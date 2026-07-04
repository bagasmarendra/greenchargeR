#' Menghitung KPI Stasiun Pengisian
#'
#' @param data data.frame transaksi
#' @param charger_per_stasiun jumlah charger tiap stasiun
#' @param hari_periode jumlah hari periode laporan
#' @return data.frame KPI (utilisasi, energi, pendapatan)
#' @export
hitung_kpi <- function(data, charger_per_stasiun = 4, hari_periode = 30) {
  data %>%
    dplyr::group_by(Stasiun_ID) %>%
    dplyr::summarise(
      Total_Menit = sum(Durasi_Menit),
      Total_Energi = sum(Energi_kWh),
      Total_Pendapatan = sum(Pendapatan)
    ) %>%
    dplyr::mutate(
      Menit_Tersedia = hari_periode * 24 * 60 * charger_per_stasiun,
      Utilisasi_persen = round(Total_Menit / Menit_Tersedia * 100, 2)
    )
}
