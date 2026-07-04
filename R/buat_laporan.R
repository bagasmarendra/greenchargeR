#' Membuat Laporan Operasional Ringkas
#'
#' @param data data.frame transaksi
#' @param path_output path file CSV output
#' @export
buat_laporan <- function(data, path_output = "laporan_operasional.csv") {
  kpi <- hitung_kpi(data)
  write.csv(kpi, path_output, row.names = FALSE)
  message("Laporan berhasil dibuat: ", path_output)
  kpi
}
