Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789146;
	b=4ALPiF/A2+3Pz3F+4AyNyHqn3F/LsHowBkrMG9NYx+MnUEV7bdCnvXqM4FxQiDZebMvD
	 Z1lj90zjKl1GVT9od6Tb9h3rAPicP4roOhhwAVCVplrLHn0mR2HMtouVUzO++p//PqCi2
	 uB67qh6mhjaR9pAvIwiYl8UewFSI6uajZyETzbZxBKXT+mPrpyICd2p+/6XuWkmmMKMwh
	 dSLiUjRVKVbbyvx8v9IrC9gErgqgqczKBXI3EFYqgJKTsiFum/WG4HtxWilDRKTIEKfko
	 bmvPAS3EmPvi6joCoFgDdjMxl8F1geBpkkcO9qUipn4XMonnvLdPvcxzEFVC1ICL/sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oulgISQK78WxQfPsDoA7EkiYbp3yN4JMFqMvoY6n87A=;
	b=kmpAbpSQqdHEkhsZWHACsvP+zpb3Gz72oTqCPMdlwRi1Py3YbSvhGroD1vAFUPV5T9uO
	 uS1f1/7WezzWnQakdQGE2viuJ6jtEaqpPmv4K5IfzZ5NmkbBfqUJrPH58DD46kFsTMEvn
	 thqeASP9/Gzq8y2hZXsQfV5GrcOzXCcG56PSjkLoZDDcSdC0k14B6ZieWrQ7thkrta0La
	 DKxB55TDUp+mNfEIwNsotTHH9Q/i5atZ3zqj4PJNhSBN1WykE1ZpIUrahefmvDwInT87W
	 Duc17GmB2r3ifLDbPvaip7/yifLZ6dhyOff12veaJpt+OgU5UnznhoSYkPE+0YKc19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gsCTXIvw;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027A8606A33A;
	Sun, 20 Dec 2026 17:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027A8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gsCTXIvw
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKE3Gru1283546;
	Sun, 20 Dec 2026 17:52:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=oulgISQK78WxQfPsD
	oA7EkiYbp3yN4JMFqMvoY6n87A=; b=gsCTXIvwWpI703WMt50oH7K/SV0sLzy8c
	0LopSO4Zmq7TMP5cyU5zSIirJ2oN+ve6qAU/Z64ktcKrg7rqP4Ww6rCs8ZudgBEt
	yN5LjKkjd5AlrTk4jF7RFF0Z/o46ySEn1VaAOeeF7YImRs4PU4IulumIy44zD8V6
	ff6fzRTmA75Q+5Q0ouYOG0PZgra5/hw3QNAlyeKpMPh9ssNx+Sl+d2K5qI0+4JG+
	ltLHo5g+bJOIilJynCxcS2FAvBIwpCkU9mF2n+oMAWzISeEkQS7WGfqlwuJkJ0jQ
	gfyGPQc7UdWEDVcd2TQ1R73z9jDegpsh324ckAw8MUNDQVXwV9gDQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkw05h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:12 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHnV7V2212838;
	Sun, 20 Dec 2026 17:52:11 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xy9sf8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:11 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHq9VG31326970
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:52:10 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8B73A58057;
	Sun, 20 Dec 2026 17:52:09 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D152C5805D;
	Sun, 20 Dec 2026 17:52:03 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:52:03 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v9 2/9] keys/trusted_keys: fix PKWM output buffer cleanup
Date: Sun, 20 Dec 2026 23:21:32 +0530
Message-ID: <20261220175139.503636-3-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220175139.503636-1-ssrish@linux.ibm.com>
References: <20261220175139.503636-1-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX0pXz1wde9O8K
 AtgwKUl91oxByYga6gX4BsCzqjFSIx9t5VHBfhe0dm66L03ZvyOMzfBB/eXXt9BWWIFu+AQR3Jw
 X5Op7Wy5hI+v3KTrQszFykXHM6adKkm9BrirF4JiN6HqcHOewSxlem18CrnaAH6Nq6YdFRrqsdC
 KDHEQz9ZeNZWk/D4UP57iesTd+MseMjVmZLxz04dNIiZfBmTSBjOSkyh887C6uH27Zp9+o07p8M
 /++pwNRx6M9drT9mCuVMKGyJ/0qh3+ZX9fU+SStq86jGsvkQcMk7SOIZ35akoy/bylZhmLhDnfl
 jVf69TjYkmOzX4kG/GnXY9j2YMDK3Zfh5KeC2CvrgBJFxNKeZl4EFIssSjUPatwWvDHFbyMteGf
 Z+rX7wrqDwbL+jk8dtLH9BQVNCRjK8RIe/CPCvHeTFsA2qY8gDh5pXim51Eue5iYzjQHQ7odzp6
 sqcxWg4h7Pf4QBOUd8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfXxNCEaoUuDWYy
 KmxF+O4/petNLMKk/LA2qBVBwq6OKCi85/bL1xPwuVYb0s4p19grUq+BS1R+N3MfUfTeGU9a5RT
 jO4iuCNcheCrvwVtuW3Ez3PHftqgl/s=
X-Proofpoint-GUID: JClzNV2NUnz7SQbwMdv_1SVYc5hJJp_7
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2815cd cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-ORIG-GUID: LYuQg5cxdnacBBlQWNST2qza5ZuGxGzY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200049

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

