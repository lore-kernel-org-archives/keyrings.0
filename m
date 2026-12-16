Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418256;
	b=Ih8Zpko3cRhJ9YNOK9K0TLeHIe/KyIsWnwTSzMghiomGm48/1feUpTlvVZYBKIZAW42/
	 yWWslkcvujY+YFnRblk6WiAGNTGnf1VkOUd92r1RCxgEO+WT3eGff+Biczz1jBPLossEZ
	 +1+wtuVO/oz9SNE4R6WTdI9zLRM/weo5pjZSso0s14+1YamsoXFk2lX2FH958KA8s+NWD
	 i60E40ke/OQMbT5i9Jw9SH9LOGSMee9rw314M6QtbOF3Si8n7R2j27OrDu5pnLXa03c8B
	 wW+6IEjRy7di7Mq/+Byv+9eJiGyexykrB0UaClhVKEiqRFdcYx0PmtuzdAhfYg9nqyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wkIkLjsYil4uqf1v4UsE98HDXeYkMvaznjRJo9MFP3s=;
	b=LA6tIxJzCVV3m/Grqfkl57bSYpZ0uOkJsC+YU+RHxUZkMCoPGb4ES1hwUHgLnvZLk8kH
	 4seIs3FzKvVJhc1/wQeYvQPTIxy/6nmVZmk6UeZcjtWNDrF7OE/uM0C/ZkurNChVEV4Hq
	 B1/KFkXEMt6Y6mO+NbJ3h7DRdO0pOmJBnVRLzl9JKBbcMEBC+xVVjvSeroTC2kQalxaFI
	 66nZVLYOcebUYqFIlHiAYFGV3go+RNcHqohW5sQgIQBDL1HHxYMKEm2vTzqxJ9JDl13Kl
	 rgSSVNzg0YCi9Jiz3MaamB3eetn7nI2goiENRmJd5T+FQ/99B0uraVAHt6qNQexdFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XyVlMuZD;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF11606A327;
	Wed, 16 Dec 2026 10:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF11606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XyVlMuZD
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8UJV01941663;
	Wed, 16 Dec 2026 10:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=wkIkLjsYil4uqf1v4
	UsE98HDXeYkMvaznjRJo9MFP3s=; b=XyVlMuZDkTMBnLzD3QQjaz/ZZlKfA9cPa
	T2rHfg+DhnFBtDaVxlnQUE9NdutofeGZ6PtderpB1110Mkt5nwIGZD0AhGKZeHCI
	QVj9XUbt/83CmgnZyuFw7BHqtleNPmkF2yqoOKrm4IEjTDJVC1Dqi1eQyzTYJSW1
	tBAWxHTGkwxtx9LeB+SGtIg5CBU1g7oMItdowsYGlbplXnzrh7u5dxJpZd5uQ/+U
	lu9b7gdPwfjaX9n7bYZU28IKxIE15QDWy6Hh+mv6kjXNhUN68u1+rNhTcQlLjahd
	MmjBbiXqRkMSCmeNSMm6ZdXnULhbd9KVt2eZ5sJ/to9INGwL0iKyQ==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfvkm5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:39 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JOHI714926;
	Wed, 16 Dec 2026 10:50:38 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h5xxt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:38 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAobvw22872766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:50:37 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F2B0458066;
	Wed, 16 Dec 2026 10:50:36 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 42E5B58058;
	Wed, 16 Dec 2026 10:50:31 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.109.149])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:50:30 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v8 1/9] keys/trusted_keys: propagate wrapping key generation errors
Date: Wed, 16 Dec 2026 16:20:11 +0530
Message-ID: <20261216105019.981823-2-ssrish@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216105019.981823-1-ssrish@linux.ibm.com>
References: <20261216105019.981823-1-ssrish@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: KinqEpm2SQOkPriu4wU0pGBckkQyywun
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX/aChcrCnmrCP
 GS927H/KKp9J7Udnbg7stZVh5vTJcvhsAuoTKJn7aVp8csGXMN+UpPQ4G/Gxq5A6maLOPW5cf1M
 m7n3XXoakvhUaE7QPt9q5gk3cEBwsqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX1ugYRyKqdNhM
 oV2LpF5oyx6WCu0c44C8OO9CVCcQQfKrFYFrBUGf1IU/sfWs4zr5ibuwXX2qVMtkNPUEM0/I8Wt
 03VNvxte/xXy958JCtcTrjy3fCQ9HNjKBClcFJUOfm3iwmhpHdPd5PZb5y/m8nV3aIW8B+aG6VC
 etui9B5uDdz2q7IlbDeG+oXGZXlk6QNWoOqK9ibcW+RmLEpQy8ndlqrB5TEjXiT81lCmuuiTyza
 t3KMD4Pxh+jSvEp7OpDw9H8FWhF0WyFxG9ZwbGCC8BNujr1AESWdVgQ6DmD56wtRAyNj8IrZXza
 eGbDw9e33/I3Ua/21VnDs6jgzVayz7rbgHyRdQvtGf/AA+XCl91il27+H4QtJy5pJhCHedm4cRr
 +ENXVjTMBXicm5Tia23nOXZBZVvpChNMXelSUHM3IeRhjkqD+xXIQxqnzdDSnA0QA7v9Ni8e+5e
 lUHoR0XuaL+lZjAgO3Q==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b226cff cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=lcsrKwFQpPVmGjjwOa4A:9
X-Proofpoint-GUID: Dv17ZQCZPJkSLJrBo3eFnx4HUWKcbvhM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041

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

