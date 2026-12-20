Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789139;
	b=IOrffjWXX+hlED1IAB14Ar2bzGIjTKOdLueDPJuo0/EbXWxwN+oaJEZF2Ljp+MGUlNIi
	 Ns8oL9Tf+pdZRPX8k5V0gl7o3q5XbBSvOxCXcSHXyTSozIPa0QudEqnBRDyWmxmtFj+rA
	 9pjSQiYZa8s5FGkKOR5qiefzZUhJRlpgm429IB7aJmwjvfoZiYaqQK4Q35Z0qN16RcMmT
	 DOKbZ7xmnDmjvhMGN8fTiCHwzPs1og837OFVINjLOMflg3nEO6DrgGllF/4TCNcfp7mgZ
	 aShyhBRZ05/ach9tRUgK9ZuwzcSBMDbUu4qFjjp0amzho7xFOZDwPfD6cloAhUmZ21Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789139;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wkIkLjsYil4uqf1v4UsE98HDXeYkMvaznjRJo9MFP3s=;
	b=B0YdDbRM+Qr0QqwYRqd4B5PNmJ6sKTprh3Uo6o0uhJDFa2rF1DT3FWDEhbnDxeEySig4
	 Mbygb9b22TxjB0x2tICBnhuv/90FWiUSC+0XgJcNX3ic+gqr395sZhhQPPNp4Ab5mUgqZ
	 BSyMfs+FejGgL6eJ29ITZ0eFBJkC58e17ULsbXSb2/BUsysSDx8YecGimPgTS60njopxN
	 TuoZqpXnjmo/DgX3FZ9wF+aMLQq2STzHmOHYgSWO8XFM196+ZJVuf6N1elkzaTB4zhYjM
	 JId6gssl+hrfGBjjMlk+puWS2YOSk3H7tz2CFWlsbdPn0mXIDXPROkBPiYzgnVyts1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e5akfsP6;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8336D606A31A;
	Sun, 20 Dec 2026 17:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8336D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=e5akfsP6
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKE25R22898264;
	Sun, 20 Dec 2026 17:52:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wkIkLjsYil4uqf1v4
	UsE98HDXeYkMvaznjRJo9MFP3s=; b=e5akfsP6GWxaYfRqLSx3M1qDpZxtI6grH
	77Eup8Rrnjo2hH2yHm4rxuo+dqwKtKKe636XUBpHTWNVPnlID06LLgp3wH/CUpSm
	V7OqEW1U9tgClttH/Ce3ufcE2xWFmoIYZ8z+9iili6TiatExVcgAxrbOpFL/g9ow
	iCKpIIDuCdhX5PCAQev1N8Z4NV0AkOOcAYa7w4Izbqi/D0nWSSNcGhkPNw0rX3Ya
	Swzi5iqi58va6eeQjR+E/iePjOCZo33Xb9NYI8+mnHdmAwWYnwnBfXas6q8QGmPN
	wACXk4B3tUlSgXZ84CwrCOTPW45h9fBzid2BMAoyI/Css5rFEkklw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusmy8p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHnxef1487976;
	Sun, 20 Dec 2026 17:52:03 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mva486-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 17:52:03 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BKHq21S26608128
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 17:52:02 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 723E858057;
	Sun, 20 Dec 2026 17:52:02 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AFDCF58058;
	Sun, 20 Dec 2026 17:51:56 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.84.154])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 17:51:56 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v9 1/9] keys/trusted_keys: propagate wrapping key generation errors
Date: Sun, 20 Dec 2026 23:21:31 +0530
Message-ID: <20261220175139.503636-2-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX4/9JttzsI0a+
 hKMdQVQoRWJ5TFyXQoNq/jPGd5XAVminOJ+2J78UqlJNWVMrCa5V82nwUYFnoyfVB0/ofoB0WpK
 zRHC5gaAfDpo4UjLuv5yHyRy8jxy3OiaNuZ4+lDVIkqo+/zLG1X5lwvuqxWdHnrl/2+8RIcfJaF
 RC+/zMOqU9JlQq8PqRgzbXLVP18T+PFkIxzLYwTUo4XO7OI1P4WT/OAFMuDeKq09nAeqvPAjLQu
 eIiswZpqaIaU2Ct89wBRWhSPcLF2D2p3uKHb40e7G76wRYCyRYunxKyAn1vKsCZGUO9ie4O2DfI
 7jb1sGvCdeVQ1UffcQHN/0ERws+ZvZur8bYQQO8LvjWKutFRCkK+brvlsHdwWtx7uYqSh9TTbUf
 tDhdc+m39UPxtSw7iubXjjaKb7iTZ0uENWpZ5D/rRlG8q566J+LbT+2G1Ww+iwqI+q+lgeD37tc
 h7eHCngl/X4jClTsR6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0OSBTYWx0ZWRfX5RI1numFTRLP
 TcqgB04x1yrHCPCjFgQb8vHp2oRQ2dN+I7pMvBx+rd/ZMITKX0s/toZ3IwXj5FZSRpRtTYcHTFQ
 41GRJhtKgXio/AuRKJaEJL+oKIIsGC4=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b2815c5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=lcsrKwFQpPVmGjjwOa4A:9
X-Proofpoint-ORIG-GUID: E5DgDWMbxrpbpf5nlNqM6wS7C2EViFzB
X-Proofpoint-GUID: oMFvZPmmECe2BjSdWHRgQYTb2EOSp4fS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200049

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

