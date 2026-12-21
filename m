Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843895;
	b=B66DfRXkiCrNat6LXJqnvPe4lEG8UH2aemDO9XjulMUFDbDmwIcwVo2nhnlNRivO+7fH
	 QzqEW6NPWmtb96VW863Q1pqnJA0CeNjxaqtIJKHKFAZ/1Oyez0blcgsvA5iqZkB6ACw3y
	 DuozJshjLZPmgwDYhwc2/xZOkKatpoueKs4vHEJsRKipTa31oEnat2GaZ0uTEgoVh5sTz
	 nst3VTMRIo+ImBYwWche6+pmvUf2Zy5pRtUP4J35PLF04+moHRVbPb3/c2FSMzGFZxAT+
	 mJyW420UlOzXQI/m8mwM8LkrWG4/UZEssKkstxe56qkOf/GVgNX3yK+ROhaSPE4KCZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MXblX/lOngvla/AOutw3wqP8PusYRFiHsVttuaOnhM8=;
	b=TOgSb8sYNYbRPgrXqk+9wZZ5VdMzyvnBRTn8PH4XrTnwNl6yjlPHTldT4lYgjYflwNUD
	 Q8R8n09h5ixH737EepBUTBIqHu96DCYZPmM9SLVG64JvnyLWuTx9QR1++9x7Hh1ixyS9N
	 3yqKU2v1nVtD8AnOtMyLxNednjXWKyUuXv1cX003i475Yu0fbYvWDMeAxzimNKQdTgBat
	 olB4w6gU4jvBnnfFqwHzRCV7AXqsSncvocTD+7eq+bVbF/2ZhWP7+jctiXve6ILx8UNPr
	 dQ3LQ2HpeWspXyqtJbrtRJQnFy5kWi9UZFjniqSYm4JMS3nHPRz4fJ+UPwR67Ly6oWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="htED/cn2";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE2C606A31A;
	Mon, 21 Dec 2026 09:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=htED/cn2
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80DWA996694;
	Mon, 21 Dec 2026 09:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MXblX/lOngvla/AOu
	tw3wqP8PusYRFiHsVttuaOnhM8=; b=htED/cn2G8SGpRe4/SykVkrlFV18Oivqd
	4BPmOG1zm2xsGqkbHRNhdR8VJoeFvXJMlIV2afeQ32IBoU+ln7lfvak05MQhg9IQ
	E+58OBt4ahiJ2vJvcDStYX9WWT0zsJqrdHs/A3L85vINQqqvaK7XhyPDETCrmUiQ
	gjZsRzFivNPqTZO2LS8Ti3l23zjpTQMFvwAqkfnCFgP45izcE9u5SeEyTcADRBbe
	YqYVRx2LcDjgeKiRvregS983BRcy68xCiZYMyP9heSghqARDSGbvZOOnhT1o3XDA
	YmuuUiVpmv3Gn1pIN9+3d4JQ3S9fpQpoK7dVw5hBH26Nvjeha7/ww==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uen2kr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oRWb3089067;
	Mon, 21 Dec 2026 09:04:40 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xybum2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:40 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL94cJp54919674
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 09:04:38 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 591EA58060;
	Mon, 21 Dec 2026 09:04:38 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CEC8F5805B;
	Mon, 21 Dec 2026 09:04:31 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.197])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 09:04:31 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v10 3/9] keys/trusted_keys: clear sensitive PKWM buffers
Date: Mon, 21 Dec 2026 14:33:56 +0530
Message-ID: <20261221090402.848667-4-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX3OeJ1x05Aq1S
 3egHgDHIopTOpkqMGwl0McLrf1a9UMPl88H+IsS1znypzsy2MPFnYmctSkJLK4sJvQiGc5D8hON
 MtTPNzrfrHSVH7zINdOm8yTamY9vIRZdK1A43XfMGoFtis9+C8xSeucjxdLWBGmGkuoQlGZ8kcs
 F5v7xzhR0k9s/JAu+d7Mcf1D1FJ0QvJdc2VanSBa/4B8bL8cs7CzhbrXJgpSQvMqh7aI6WL39GS
 SW0dwE7XpYh0Suhbo7iUDZDaAZncBR2QgZeQ0k5dDcfEGEDboKPgyPpUbsn7OPM5n/rYESx7+3/
 yXlPfXlyyv9KutsF8vRPCsKiLPK09Fz8AQ8v4QLadvlFjVZDIvlbSGdew/t7/7DXEDlPNbJRj6w
 bI0jtXDN4Y6baHqYYf0XzclhH+9HFqY2vr3xq2qotKABtA0D46seTMCwtmrW+Ish9vlXFkD5cF9
 8QKiwVFZPqP6oy7bjqA==
X-Proofpoint-ORIG-GUID: MFn_ELX4FIt2MtcoveHvxudXtE5u6CaH
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b28eba9 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX2eqKC76kkHOF
 d1WoDVsU2kgwBNJ7qVe/Zv+zVlEKKqfHC9FvMjR3GAfiumyFAgpOEazF8gbIAFvlSWs6RBX7eRX
 6J+4Z9EMmYy8y33acBhDfQVeIbolaV0=
X-Proofpoint-GUID: FKsHRZbn90JZgA6izjeHtu4UtYONYOUN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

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

