USE KampusDB

--CROS JOIN
SELECT M. NamaMahasiswa, MK. NamaMK
FROM Mahasiswa AS M
CROSS JOIN Matakuliah As MK;

--Menampilkan semua kombinasi dosen dan ruangan
SELECT D. NamaDosen, R. KOdeRuangan
FROM Dosen D
CROSS JOIN Ruangan R;

--Menampilkan semua mahasiswa yang belum mengambil KRS
SELECT M. NamaMahasiswa, K. MataKuliahID
FROM Mahasiswa M
LEFT JOIN KRS K ON M. MahasiswaID = K. MahasiswaID;

--Menampilkan semua matakuliah, termasuk yang belum ada jadwal
SELECT MK. NamaMK, J. Hari
FROM Matakuliah MK
LEFT JOIN JadwalKuliah J ON MK. MatakuliahID = J. MatakuliahID;

--RIGHT JOIN 
SELECT MK. NamaMK
FROM Matakuliah MK
RIGHT JOIN JadwalKuliah J ON MK. MatakuliahID = J. MatakuliahID;

--Menampilkan semua ruangan apakah ruangan tersebut sedang dipakai atau tidak
SELECT R. KodeRuangan, J. Hari
FROM JadwalKuliah J
RIGHT JOIN Ruangan R ON J. RuanganID = R. RuanganID;

--INNER JOIN
--Menampilkan nama mahasiswa dan matkulnya
SELECT M. NamaMahasiswa, MK. NamaMK
FROM KRS K
INNER JOIN Mahasiswa M ON K.MahasiswaID = M.MahasiswaID
INNER JOIN Matakuliah MK ON K. MatakuliahID = MK. MatakuliahID;

--Menampilkan matakuliah dan dosen pengampu
SELECT MK. NamaMK, D. NamaDosen
FROM Matakuliah MK
JOIN Dosen D ON MK. DosenID = D. DosenID;

--Menampilkan jadwal lengkap
SELECT MK. NamaMK, D. NamaDosen, R. Koderuangan, J. Hari
FROM JadwalKuliah J
JOIN Matakuliah MK ON J. MatakuliahID = MK. MatakuliahID
JOIN Dosen D ON J. MatakuliahID = D. DosenID
JOIN Ruangan R ON J. RuanganID = R. RuanganID;

--Menampilkan nama mahasiswa beserta nilai akhir
SELECT M. NamaMahasiswa, MK. NamaMK, N. NilaiAkhir
FROM Nilai N
JOIN Mahasiswa M ON N. MahasiswaID = M. MahasiswaID
JOIN Matakuliah MK ON N. MatakuliahID = MK. MatakuliahID;

--Menampilkan dosen dan matakuliah
SELECT D. NamaDosen, MK. NamaMK
FROM Dosen D
JOIN Matakuliah MK ON D. DosenID = MK. DosenID;

--Menampilkan nama mahasiswa dan nilai akhirnya
SELECT M. NamaMahasiswa, N. NilaiAkhir
FROM Mahasiswa M
JOIN Nilai N ON M. MahasiswaID = N. MahasiswaID;


--SELF JOIN
--Mencari pasangan mahasiswa dari prodi yang sama
SELECT A. NamaMahasiswa AS Mahasiswa1,
		B. NamaMahasiswa AS Mahasiswa2,
		A. Prodi
FROM Mahasiswa A
INNER JOIN Mahasiswa B ON A. Prodi = B. Prodi
WHERE A. MahasiswaID < B. MahasiswaID;

--LATIHAN
--1. Tampilkan Nama mahasiswa
SELECT M. NamaMahasiswa, M. Prodi
FROM Mahasiswa M
JOIN Nilai N ON M. MahasiswaID = N. MahasiswaID;

--2. Tampilkan nama dosen
SELECT D. NamaDosen, R. KodeRuangan
FROM Dosen D
JOIN JadwalKuliah J ON D. DosenID = J. DosenID
JOIN Ruangan R ON J. RuanganID = R. RuanganID;

--3. tampilkan daftar mahasiswa
SELECT M. NamaMahasiswa, MK. NamaMK, D. NamaDosen
FROM Mahasiswa M
JOIN KRS K ON M. MahasiswaID = K.MahasiswaID
JOIN Matakuliah MK ON K. MatakuliahID = MK. MatakuliahID
JOIN JadwalKuliah J ON MK. MatakuliahID = J. MatakuliahID
JOIN Dosen D ON J.DosenID = D. DosenID;

--4. Menampilkan jadwal kuliah berisi nama matakuliah
SELECT MK. NamaMK, D. NamaDosen, J. Hari, J. JamMulai, J. JamSelesai
FROM JadwalKuliah J
JOIN Matakuliah MK ON J. MataKuliahID = MK. MataKuliahID
JOIN Dosen D ON J. DosenID = D. DosenID

--5. Tampilkan nilai mahasiswa
SELECT M. NamaMahasiswa, MK. NamaMK, N. NilaiAkhir, D. NamaDosen
FROM Nilai N
JOIN Mahasiswa M ON N. MahasiswaID = M. MahasiswaID
JOIN MataKuliah MK ON N. MataKuliahID = MK. MatakuliahID
JOIN JadwalKuliah J ON MK. MataKuliahID = J. MatakuliahID
JOIN Dosen D ON J. DosenID = D. DosenID;