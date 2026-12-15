Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324357;
	b=eWn1Nd1tD8bKFfAvtZ+VfNvODSS2xN9YEAsOX5UI/WfEXkMZse2nffzEMU8k++o/TUOa
	 F/KLclCVWoduJ6TQKPxVFB9krKgha1T6HAAcv/EN5YS0b7TIxliFOX1hmBeTwOu3CdXMZ
	 EBYNzRDJwCtrx3r10gcaQ7/FcA1xwsQHXaG0Wba0fvO8FVzzfFH3gd9xl5J1MU2o0cw6e
	 9Z67/vpWHz7KdNNLORYtjM3bPZMXlpm0Qc37pB0mE5hnxdhGmrpAgSaz8y/eD6W5bFVD0
	 turYd2795XSyDPtmawEseMpgDclE/ruC2FC3S2/PukaASUPHuBWW+sLWeV3fEe841Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324357;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wkIkLjsYil4uqf1v4UsE98HDXeYkMvaznjRJo9MFP3s=;
	b=a5YHgi61zMr9mTAF8Axu7mpOnZ7WKjK2/fIcq3UYlRt5RYgPUL8GhrqmBimnepidCvGJ
	 VaNpl5wMOGI6fKNPhyDTLyPqZ43+aKEh95jJJ31xO9sCUoYzCCEayc7NiXWIApDYqzAcv
	 aGZB3UjZSSFi9U3XXxJWn4TD8yBsZGocSGhnx9O9LWTQAq7nIUs8gz16BKDXNMgIHmWYx
	 DcxkZnogqGlziyadj6NEHVZrWfVVg9W+DsZRLf6DLmbBVmMon0H4LB5CcZqlwbBZuCvKC
	 dz0hmFiteCV7lwb/fDNG8EQ0jfiHs9z39aiaa6y1kGIY6+g/ga1hyhyO/PypiRM7vAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EX8we1IK;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D625606A324;
	Tue, 15 Dec 2026 08:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D625606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EX8we1IK
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UFb53488849;
	Tue, 15 Dec 2026 08:45:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wkIkLjsYil4uqf1v4
	UsE98HDXeYkMvaznjRJo9MFP3s=; b=EX8we1IKKqDuF4gj+KHv1y9wbQA22QnpB
	hhzNQm9nntmS3ZKiXboKLo8z+Jt07u0gWKU3Eut0bvg4JexEXnaxVU4NoZUTRHlU
	Zjd//SsHGYQQ5Z9UaEQKg5rVCZJETYhqu2eZLy1O1pRDHYGcCCYHgGADcloYRriI
	U+btlyZDwZsg869WCZ19Sbh1REVvYmpU2W+pdtnKV41cN92tKEStILp57Y17Qa/l
	z7zyRH5RtguBb7qW/VIVwTTZg5OjqE0MumfZKyu5914qs8qWF8Xyjjp2v8YTSOn5
	DcT7Yoo6Iw0yL0Vj+DXkG/kW06YKSo382Po53gmU9Da9vFHyikNGQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbds02-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:35 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8Q4XY740348;
	Tue, 15 Dec 2026 08:45:34 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtggege-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:34 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8jXAs12386844
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:45:33 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3D34A5805A;
	Tue, 15 Dec 2026 08:45:33 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 59EFB5805C;
	Tue, 15 Dec 2026 08:45:27 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.122.238])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:45:27 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v7 1/9] keys/trusted_keys: propagate wrapping key generation errors
Date: Tue, 15 Dec 2026 14:15:08 +0530
Message-ID: <20261215084516.445037-2-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215084516.445037-1-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: qX-3lXgEXz_ibBi1ZWhF57iRiA4V2Yeg
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b20fe2f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=lcsrKwFQpPVmGjjwOa4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX/XBS0UWnEcDE
 XvtPalnYocdn4jL/hB0LZYYQppq++0aGm1UmMzPL76KTsnB+QvoH9kiM0VFXbcmjPtDLnCZlQEz
 cNBWG5mCnwkVz20q/H088iJ9iL/31itez6MkU3zQQH18OcBX8UISeqrNYzQMWekrprJgfX1Zd/d
 X+7u9UliwOgZWmxuzLLJLAp/mxnkxS6haGH4/1PmbGO1qgM7z3LvfLniBbJSXXJJFDoayCHwB8N
 Yn7iw+lLMrgAB6LqTZkBYodooCZR/iweKn7R21ZPVQb2yRzD9cwwC6Se7QLhI504StCe5EOj5Pn
 rtQJfnMzEtP6KVtCCuEBdxM0LLBfiOp3eFnI5de0un0xH/BDJmnQbua0t9AGU2sI3XFP2C5DTtO
 u+AkKY0Z4a5yG5rYvEgHEsuH+JvoNQcSDTnbDZMoFPtWSv/0hE4qz4Gy97yFw/dhlqXHzTr4snp
 txdAOjWcbAqqEW2LaJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX+jBgfKv0WCoJ
 5STg+IEeVFH0omOPA/QJ7dA+tV2ZTgl0skxhmKY+3T66ROtmWZn0hc2VdPxG0lMvOXoGRllP6gQ
 L7sg6ksa5+DhFr/96ZoLUfvcZUapJAs=
X-Proofpoint-GUID: 5xZqZjDJ9HaIPBkrdFh0iRHs1b-fQtNq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

plpks_gen_wrapping_key() returns a negative errno when default wrapping key
generation fails. However, trusted_pkwm_init() returns -EINVAL for all such
failures, discarding the original error.

Propagate the error returned by plpks_gen_wrapping_key() unchanged.

Fixes: c99fcb0d735b ("keys/trusted_keys: establish PKWM as a trusted source")
Cc: stable@vger.kernel.org # 7.0
Tested-by: R Nageswara Sastry <rnsastry@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 security/keys/trusted-keys/trusted_pkwm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/keys/trusted-keys/trusted_pkwm.c b/security/keys/trusted-keys/trusted_pkwm.c
index bf42c6679245..422f752598e1 100644
--- a/security/keys/trusted-keys/trusted_pkwm.c
+++ b/security/keys/trusted-keys/trusted_pkwm.c
@@ -170,7 +170,7 @@ static int trusted_pkwm_init(void)
 	ret = plpks_gen_wrapping_key();
 	if (ret) {
 		pr_err("Failed to generate default wrapping key\n");
-		return -EINVAL;
+		return ret;
 	}
 
 	return register_key_type(&key_type_trusted);
-- 
2.52.1

