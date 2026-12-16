Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418268;
	b=wyec8g7zvIuHgrwnih8wGI5x8MbaGUWAboHBgd217G5Ppw55MJogYjJVeh3Azrss+4+Q
	 gzcQJo3mHeFGjoORrWDhu44x19esTeMuM0Gj6+wD4TH3clYujs84EAQGceZ9u2cqIm873
	 b+/ZI8o5VXGHwfHGyV3U4CJX+inD8cBUuWG7yDb6+4Jn9Ou8rEODJc6a27yzyCNjmENH0
	 /mU8mSl7vRaknCWumQ1DTo5JC0ltORtHkJQDHo8GcvT28cgJiZvCsUstsESTt8jM7+Rvx
	 lxU1nYey4nmKYRpYwh4y9dbTPl3p6S4Qw0xr4OFQcjyGcjzeQ9Pc2o7xH8NH6EK4SCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MXblX/lOngvla/AOutw3wqP8PusYRFiHsVttuaOnhM8=;
	b=NYvBkHtF9Jaihp2BHKHy8IJQZ9/50VrVTb8aBrKatH3GT7tFLcX4n4JrvCHBPFJkt/6k
	 ZqUKVOKeCnzdHjeGTilhyxSVoWWLUURyGY/fSjtvq+GmB1Gg5K5qWYxfnI2m71TyLeIRS
	 XQ5lbXdge1XUsnZaVuNEEAHc6r4Ue9/b7aEbDtM3dEn3xW6fiSC/8GKWZc3GQ7u9oVjeY
	 MFmrv7Tq1ggp2k4Vpdi1UUZdsE/PvRrU1vg901mrDhO3r3rKETwpZQwR36zRruA45nRPq
	 uZLQIXhI8qkLbqd+pJdJdZz7ErK0bFurzTWa+rYFVaNAOg8gMI0VohQFEFIgpphlfIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ihe96uqr;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0D0606A326;
	Wed, 16 Dec 2026 10:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0D0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ihe96uqr
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8US553252363;
	Wed, 16 Dec 2026 10:50:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MXblX/lOngvla/AOu
	tw3wqP8PusYRFiHsVttuaOnhM8=; b=ihe96uqrqnJAfeTVAJ2HzGpcclrYR8QjI
	7Sw0ej3AzMWLKuIDhfBoykxuGtBj7BOPO8NLiEbQW30gkjsDma142SNuFcp/aOz6
	vFd6VgEtNE5JX4+/GXrxs8tbifJyMUo7qDeFDgBAfgq7ejYc8bbTOBYNKXEHEntQ
	MC07L6Cfkuk5QXZ9Ril00TPxkjfJbXBBRq+zK/SJHRskZMSCl3fRZsY9FSN4N+Ng
	3hDEbn4iPtoPBbfXMjSOP6FjePkL0S4pl+tllEXGZ8xA1H669tQqziYw5xnt//Y7
	/pP7ON1CaR2OEmGh9jCsvoHYE5e0rR0WvRrQqhIC1yOCKK98RhSVg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmmq0u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:53 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JNRe3073955;
	Wed, 16 Dec 2026 10:50:53 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf8qn4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:50:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAoqke26608372
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:50:52 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 12CCF58058;
	Wed, 16 Dec 2026 10:50:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F08F558061;
	Wed, 16 Dec 2026 10:50:45 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.109.149])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:50:45 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v8 3/9] keys/trusted_keys: clear sensitive PKWM buffers
Date: Wed, 16 Dec 2026 16:20:13 +0530
Message-ID: <20261216105019.981823-4-ssrish@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b226d0e cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-ORIG-GUID: aMCYvjuxDcfgjC3gZrhAFTpWUsdhCdYk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfXwLBPDaNFnq/d
 iXUv05nQreeVQzxU2wRrtU94TU3ZExUXBBnaG54ccHppk0XeLCzgrs0LrwQF4ie3118VGrOgBSq
 wX3C+ouN56f7ghXYL8qhBzvP2QGAFkU=
X-Proofpoint-GUID: CM6Hh74V4dL0XGPDjlom8skLJRljDDsL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfXz/p7xBxuShjR
 AxMYMYy4jI8UPWLPMy2O4WX6HKyo6IzU8gjrTzOpWnXbez5gVoF1lgWYtJE17+Tajmeh6jbkdCE
 VJaIWIGxCneZTnlpVDNcCTGWP+fEGWuGhnup/a0iaRLUNY55bSJH5ihKoa4tt04+sYx6B0MyD4Z
 faEtk7GsSHWNStwwe6I4LNT5A3JfM+IwTDhA4jTz/McGjPWy/+dh/brD7YtCDPis6unFc9+tGMp
 pzc5eE+v4jafKNf07HqJzW66YdejbzITmgnjzoASWAG0uUHs5V8HDqMOWBrnjmCPPo/Q8pT5r3R
 ILPNIszqn1mVir83DLkh4fdsnOXEuAWS25ymwwTwxeW9V2Ix3eVw3+9wXIcF1IySfWgaZovURM7
 8bJlmuw2PIyhmLJxzs2LkkYdprQBDjx5Pr+LMiNZLYu/DMGsC2nInVUWsclNHFW19vjPf0HRKy2
 bCq1iimcKNInJorKcfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160041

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

