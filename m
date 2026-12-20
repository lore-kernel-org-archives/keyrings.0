Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789152;
	b=KqeyOPzcj3sUgMW2bG5gnpVhfTPq9F67AhpqDN31uFHoDEs1skwwku7S4twh4qCrDY6p
	 bvtaXO4+s8Y4JWU5gwDu0XON8UQ9dX6mT8gPT/i45Nn4HbZa+d5H6xSekm0xJQlinAYAW
	 TdVdajECMRTmGHjNc6gIdb5Swlh3PpGXO5rhcUOLcayUPV+qDFfwIBBsNxpxhCl73QN+M
	 nuhQQtUr73+4j3dOWT6vig+pbeHHKl77eD3EaS/RSFvbKNag13qYBknpUSZIjz2+4ERMg
	 Wz8e+rB0Tujdj93tYs+3biShfv2KtzlKU77+MFtps98vq8YqOclGXmOAvOBNftmmWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MXblX/lOngvla/AOutw3wqP8PusYRFiHsVttuaOnhM8=;
	b=2uipu7QwVbAkOTWHPA2GsKqp04tJmG0+oMRKuFSOC73kCEingRYPe1hGjzOXPOsxNvtl
	 Qv/cb1JvGVmk90B6NsgTIF87r6YLglb1yFfuvcZruQx96MCldWQrT2IZBsoxJ9FMCeaGi
	 zlmR5QJvTApHSgY6Xa7CCYWQ0JNm67qhYDHDtRUdOkPKegfomumM/DZvfGGfAL9wASOKY
	 NfLTveV1xJoB6/8NlR+Qt0i8HZe3zHtc8hIsSfJRSkRjFX54ZOIrqs7K0qkynay7NKrJN
	 0naxPGqz6h92Ley3PIVgC4y7uvge0nBtr/PYWJotCwtZaYtzQW4vGhRpL+uZHf/TH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HiXjJeKP;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5AD606A338;
	Sun, 20 Dec 2026 17:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HiXjJeKP
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKE1rG32897638;
	Sun, 20 Dec 2026 17:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MXblX/lOngvla/AOu
	tw3wqP8PusYRFiHsVttuaOnhM8=; b=HiXjJeKPyQtsKziMziyyu0q0mul2rxlgs
	05XMvDXQgWmUSnaWg2KRvL90ovnGdQzs02pJBOPaiN/xF7R4GtZhDLm2p6MOg0GX
	Rs0TzND/HIQ9G//4PKHOMIBfgK0GYjfdepGYi+hgSeu5qhpSV8P6Wd4GYSWCdjDr
	dlBLQSnaKHme/L8ZYb0cMe4OeFfTkePKGWWXQre6bjiysmfFeEmgLOY8j0ptw44O
	fuV7+gyFPifV0850ybNRLl6ahSzalCrIOSGXoEmslxZKxy+s7PNHOstrXTA7+Drq
	qwJM5LAqQVw77qcebFUgI+VaP3oqe7mSpByltL7JQPtN+x37eksyw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusmy95-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:19 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHnYP61487491;
	Sun, 20 Dec 2026 17:52:18 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mva48d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:18 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHqGeq26083860
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:52:16 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D3A0858058;
	Sun, 20 Dec 2026 17:52:16 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 485EB58057;
	Sun, 20 Dec 2026 17:52:11 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:52:10 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v9 3/9] keys/trusted_keys: clear sensitive PKWM buffers
Date: Sun, 20 Dec 2026 23:21:33 +0530
Message-ID: <20261220175139.503636-4-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfXw5D4QXJowPuz
 v8o2gwx8f87kvt3YrtOTNkTSoxsu9Ym4n75TL2mjFG++HzE+Xl/lhHk5s648O1tlP/LmVW8megv
 jWb50y0/noGbJ5mTZebFBpuIaifG0CUrKgLhl86BYYGpklV1XfiEagPfwhXtj2jt1RJZ57DmljL
 Lu8qLk3czCvG2wqW+DsCgeDH9sbt7vLOcvXN8hX3aaJ12HqaMAwLl+f6Rr3K3EAyLJHbyhbjYOx
 nD58KvuZ+3xhyQuXXFYsVpfc3Aj/xAIbkVk6ipoFcXmZEN58kVbSiwNlS/x81umoznLXIBz+EoZ
 iPjnsz7atOEwycmD0ltTSmxlI3g35hSsImOGlwePFAuEbPEef4B/IuKePnDCmo/BdkDN1kqgGdG
 +AxkdPOVlYAApWs9LSq6BjaCut7hCTfS0MOGQs28zX0dG7fFe/C8lxbT1o28C2/yQw5uvX9n7il
 25hge1meKQgzmvS58gQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX7llTWQw/DJ/+
 A0owfL5N5ANcPsJcW2hcSGk5eEHPFOqtfA1UU9VwhQZgCmV0IayW1Ag6X1qZvHqqn1WcSI5avYo
 6/SbU6x8J75c+EGGR8wwLrF1UQe4xMs=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b2815d3 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-ORIG-GUID: Imy_-8Rgj32Q3MJ6ywi2BVoWu2--qzBF
X-Proofpoint-GUID: JKwwhIo33ZZ9qvlWN7bhQ0YKgopotQYn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200049

The input buffer to PKWM seal and the output buffer from PKWM unseal
contain plaintext trusted-key payload data. Freeing these buffers with
kfree(), without wiping the contents, can leave sensitive key material
in memory.

Use kfree_sensitive() to wipe the sensitive key material when freeing
these buffers.

Fixes: c99fcb0d735b ("keys/trusted_keys: establish PKWM as a trusted source")
Cc: stable@vger.kernel.org # 7.0
Reviewed-by: Nayna Jain <nayna@linux.ibm.com>
Tested-by: R Nageswara Sastry <rnsastry@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 security/keys/trusted-keys/trusted_pkwm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_pkwm.c b/security/keys/trusted-keys/trusted_pkwm.c
index 97ffec0ce1b7..be69d2b6d46b 100644
--- a/security/keys/trusted-keys/trusted_pkwm.c
+++ b/security/keys/trusted-keys/trusted_pkwm.c
@@ -118,7 +118,7 @@ static int trusted_pkwm_seal(struct trusted_key_payload *p, char *datablob)
 		pr_err("Wrapping of payload key failed: %d\n", rc);
 	}
 
-	kfree(input_buf);
+	kfree_sensitive(input_buf);
 	kfree(output_buf);
 
 out:
@@ -153,7 +153,7 @@ static int trusted_pkwm_unseal(struct trusted_key_payload *p, char *datablob)
 	}
 
 	kfree(input_buf);
-	kfree(output_buf);
+	kfree_sensitive(output_buf);
 
 	return rc;
 }
-- 
2.52.1

