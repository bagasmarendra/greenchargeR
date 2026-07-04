#' Mengelola Tarif Pengisian
#'
#' @param data data.frame transaksi
#' @param tarif_baru numeric, tarif baru per kWh
#' @return data.frame dengan kolom Pendapatan_Baru
#' @export
kelola_tarif <- function(data, tarif_baru) {
  data$Pendapatan_Baru <- data$Energi_kWh * tarif_baru
  data
}
