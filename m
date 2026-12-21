Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843887;
	b=4R27TF6bG1/UF1LasbYop9xyibYLSCPu1GlxyzHA/qdY20XlBphSnWUm0bjtxw88lM8E
	 E/YTBh7RPbLqhtHGqtTIT2dbPUvvopiz18n9T5Mi6SWPNVGgFnfi7kd3F2hvShHyVykgo
	 Mvn6Ul+Hzy3hnmdDR0JHbPtrdFXQfVPr28u+p0AELPyCVApZDqy+rYBkefnrmt1ODHu4+
	 IpD3bmDokD9E2QOrPu1KV3lhjxCb7xJQxsWl290m3lLOgsREcAE7x8Gd6Io8Q15WJXTG4
	 WezHBMXRU3TSLq7QumkK+/2HP6BUHAIvC/LaT+8g455xoaSRJuLIn7gAuy2hKQHXZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oulgISQK78WxQfPsDoA7EkiYbp3yN4JMFqMvoY6n87A=;
	b=pSdTBFmMO57AXpPQXLgNKl+Uja6LpHm3E5eMW+rVl3d0X1LF+2e4WHlQp7FxDFXZIDBV
	 a9XilXgwDQdtHCRKEvVaOFUg8fvbSlbPFU3VjdALpNEre8CFYy6h7oAWksJ2ijSbCL503
	 jBaYxt9DO0LOshdPF67Pbpgud86/6t6hL8v/ra5K4uVszh9Y0pSs7t9k4cgXRfFk+8yQb
	 DDxl1uHp/yMPFab23jM17YM+9L43Uen477piZE/mJuxsPj5WRDSNd1vzfwY1As7Eh7a5I
	 B/1JfpSW/cHikqMocR15G3acjjX8CNR270LFdB65dMWEkhG/yyeW57BErLyv+BFsQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KdtvjS4Y;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FDB606A31A;
	Mon, 21 Dec 2026 09:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KdtvjS4Y
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL81WaV1000792;
	Mon, 21 Dec 2026 09:04:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=oulgISQK78WxQfPsD
	oA7EkiYbp3yN4JMFqMvoY6n87A=; b=KdtvjS4YD8KC7eRz4YblfL/TjDb5D830J
	I8p2Smo1LwQkBF5tiLVDawfcOR/uwiwuVvXbhyl9EV6IanvbbXs0E/rG8SQ2yIgx
	0BdIa+DfpczMXzvrdM8Aq9BT2qQ0+etWwt3sUVY8YMJ289bFn5xl/8LrSBfJLBcJ
	oTld/Gdepjc8y/te6ydsKFjmVLH9unKK4FWQsGo3NG10CYB9ke3A3ENXEXG57NE1
	yuJcHmnyTf7GV18D04pyH+BSqGTKBG2K7BaYOz/vA2yds2RMnc+KxPlU8TMc4qiC
	A+BnnEd+v+vXVsJquf3GF7MkMK9Lrc41EJAJluTPFfFqETEnkhnig==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uen2hh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:32 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oKS03088970;
	Mon, 21 Dec 2026 09:04:31 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xybuk9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:31 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL94Ui821758484
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 09:04:30 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5C4E858058;
	Mon, 21 Dec 2026 09:04:30 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C144E58059;
	Mon, 21 Dec 2026 09:04:23 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.197])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 09:04:23 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v10 2/9] keys/trusted_keys: fix PKWM output buffer cleanup
Date: Mon, 21 Dec 2026 14:33:55 +0530
Message-ID: <20261221090402.848667-3-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221090402.848667-1-ssrish@linux.ibm.com>
References: <20261221090402.848667-1-ssrish@linux.ibm.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX4iYyrX5ZncrI
 1xr/pdjkDfstIbkAjPweKTAopwv4YS5M9IHwfxW80fTTU2eZABXqzuP031reuERTyw0sQa3emRb
 mIdbm0adJJMt4r4qZPNdHcBplWioSTAf3rcD+WVS6ZNsWRxIr89i1vAEK4Pi4fSBAOmOL5EbNQH
 reeKFWLr07gBIU3K3UpN7Pv5RfSJvc8IsJkg0Pla8kMV475YMTK/ivn5ZgJDhlPG9YHIC72l/Bd
 2BNnVXGRnVil7m76pJzaTY37H63wT+ShneUe2YxHEG2+ZpCidyjfgl5v4zfgF9Ad/PQ9IJhR9Hd
 jMTahWCaiUaK7WKUjMuZs8vI2EU8xRsXrqw2IzTcWFbiwOO7g5kIYkWcxplckw9pf2U98F5Ethi
 byfsfGzKKUHC/4dUUUrdoNeQT3ypdZj32tFfW3ttodQQx8mF4mBO3nx7JFLqew96WH6i2FuAbsP
 /01NO66X1jRVuzRLkRw==
X-Proofpoint-ORIG-GUID: l8H3miKy-lwgjhik7H1-u0CzXrGQryOe
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b28eba0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX0xihMJWbBUDv
 eJo6SrtxTsDcwWO1suiNMseIbyo/OIoCAz+RldA0sxdgMRRfOc70WsHOKmF0vX5vL156mgV36hQ
 3Z26evT4gAmuwUA+2ijTzGEMHJ4/AEU=
X-Proofpoint-GUID: LPHcbxg8xKl6GK-RUjvZIwlLT46FyMBC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

The PKWM seal and unseal paths unconditionally free their output buffers,
but the PLPKS helpers can return without initializing those pointers.

Initialize the output buffer pointers to NULL to make cleanup safe on early
failure paths.

Fixes: c99fcb0d735b ("keys/trusted_keys: establish PKWM as a trusted source")
Cc: stable@vger.kernel.org # 7.0
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 security/keys/trusted-keys/trusted_pkwm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_pkwm.c b/security/keys/trusted-keys/trusted_pkwm.c
index 422f752598e1..97ffec0ce1b7 100644
--- a/security/keys/trusted-keys/trusted_pkwm.c
+++ b/security/keys/trusted-keys/trusted_pkwm.c
@@ -82,7 +82,7 @@ static int trusted_pkwm_seal(struct trusted_key_payload *p, char *datablob)
 {
 	struct trusted_key_options *options = NULL;
 	struct trusted_pkwm_options *pkwm = NULL;
-	u8 *input_buf, *output_buf;
+	u8 *input_buf, *output_buf = NULL;
 	u32 output_len, input_len;
 	int rc;
 
@@ -129,7 +129,7 @@ static int trusted_pkwm_seal(struct trusted_key_payload *p, char *datablob)
 
 static int trusted_pkwm_unseal(struct trusted_key_payload *p, char *datablob)
 {
-	u8 *input_buf, *output_buf;
+	u8 *input_buf, *output_buf = NULL;
 	u32 input_len, output_len;
 	int rc;
 
-- 
2.52.1

