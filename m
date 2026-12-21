Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843879;
	b=UecYEUlSrlICzA/sklj6U0GDxL46gYnTPL8UukHc3pVWZiu4RrT68Oxx/3yaIfwwrUoQ
	 6RF5Ci4h4zUyeCJELdUo5q+R3o1o6uXwpoGNMQvxHgRik9ukVtphCYzN94pn/bMOcfTx3
	 6Xy16WRlSYk7lbo3AsyBl2QRcxD2bHQOF0Bicwv7+QdfpGiYuNHiUV7KFbADV8TF2bX6B
	 gYdKpz87k4zLyxwat5RYDt7VpO93fptc3FKlMME4nBUUHuVI1Ti6obS4AxBVWL8nulPZt
	 psqMUecCiNzxvg/pYwe5eu55pYfGpb2SPZG5tVgs/TqrJL1v6CW4NoH9jxd1KRzvJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wkIkLjsYil4uqf1v4UsE98HDXeYkMvaznjRJo9MFP3s=;
	b=yH23DmLkyhUV2BQz1VP04p1XgEX/i+CNp8bqyzgcXlw9CazFlCDR6eqyXEGyBrL+AY2g
	 29Y16/tweinNPKZMnQBH/OaOtTSM42HG4/p7qQHp+kiatWdAAI9qoTgdHyYdzVZDpp6uS
	 1tP5lk7jS+sZz72Gz0nNvTA4o7zK8VLJ6YKf0mpFXD3aGaeMOP26eWR2WujF4EjPp/lD+
	 mEqfhDPxl+DcP5WIP1k36m+5ig62kSEaZtiTQoYrJpEzAufF2CtUppTEHyvIJKqcYBwty
	 OjIkAdBbCMnJpqinZ2PEuwfm8DGYyQXe3UZPjOs3Aobk/2zJDe5hava7ONUugtXmvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mr8vEHZp;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DC9606A31A;
	Mon, 21 Dec 2026 09:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mr8vEHZp
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80KKN952361;
	Mon, 21 Dec 2026 09:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wkIkLjsYil4uqf1v4
	UsE98HDXeYkMvaznjRJo9MFP3s=; b=mr8vEHZp/xIkh8n9ZaRUl0iL8b9ipGQeV
	dSY+FuIZDpCZwSoE/Ukq4YCybxZeHcvQqQzMttYgHHexdEZJTqiv4x2Ck8YAJLPY
	0vJfcG4NrAhUyis+rS+btlNedOnYbBpAcZ9gMrge7avG7VHRECFirlfmW9doyUci
	OWQRyHvi4az+1A7d4bx2qgy+NQcSfyqsH2blx2J/xVnf70K+b1k8GGv/SS26A1a/
	f4vtCYo0QVUJDs+lRJc5LZA1L6XanO535PYG+NM1KSSeWqN4J3rmkNZQlwPpAbvR
	+KpAKgsrZXeg1wSu74b5zPVaSy2DDmQ1ymvIPb855ba3guPDkFbNw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk7s6k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:25 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oMlv2975420;
	Mon, 21 Dec 2026 09:04:24 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pv859-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:04:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL94MxH39256654
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 09:04:22 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5644258059;
	Mon, 21 Dec 2026 09:04:22 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D6F8C5805B;
	Mon, 21 Dec 2026 09:04:15 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.197])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 09:04:15 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v10 1/9] keys/trusted_keys: propagate wrapping key generation errors
Date: Mon, 21 Dec 2026 14:33:54 +0530
Message-ID: <20261221090402.848667-2-ssrish@linux.ibm.com>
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
X-Proofpoint-GUID: sASRNkKL-cZ9_5n0xyaayR2HRHALb04n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX+Ur0XvyyB+9z
 l3bcdbtyglWTxI1O0i/Qq0yjJRS8gz+vMB4VHX6uHaYblhkZwgd7NsMnoXICfxe0CCFEpAC4XVf
 ING+w3nwHbK0VUA7TehiHRwq/Umzt2k=
X-Proofpoint-ORIG-GUID: KIJTTAMygOrLd08mwxud65gYf4Vf8sem
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28eb99 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=lcsrKwFQpPVmGjjwOa4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX5zCQPg6vZKft
 FRy/6+znw6m1suIX4+CKLjGNr9Dbxzgn3FWJ3mCn0kfm6kiaUwHHjCpi71chkuZvNM5L0Dsvk9v
 ppCQm+rSoCmed9Op6dYZYpP5nTwml3RYfOUum6/mP8hs7auBGnDEOg2csKhtOAC/e1URrnCVMiG
 SctEFFr1L+I8NLLD3q+4xmHXSRPL/CpZ97nEu7MXiQm+eOjdrksso5K74YWrBzmoMovpquYPgwF
 VI52wDibX9/A05B9RL+Lqd+WlH+v+mezGGU7tANYVxcJ2wKH8+halcmddU+GPR6ZJUeG5KOuc40
 1ORmp1R5TSA5Jp7wWU/V2IUBpoHJGTFHIUdPwg7B2wcujMV3/wLWDXICfoiOVkxiR0x77BfCojt
 OuuyoZmh6yDotbuWeydF2colcGe3zFl62h3EQnLN0QQzBvErQlZNgQdpJzPvd2Wj0xEv1Jq6Nd9
 JKbYgNZsMLiJ0VcVjKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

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

