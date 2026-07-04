#' Memantau Penggunaan Energi per Stasiun
#'
#' @param data data.frame transaksi pengisian daya
#' @return data.frame ringkasan energi per stasiun
#' @export
monitor_energi <- function(data) {
  data %>%
    dplyr::group_by(Stasiun_ID) %>%
    dplyr::summarise(Total_Energi_kWh = sum(Energi_kWh),
                     Jumlah_Sesi = dplyr::n())
}
