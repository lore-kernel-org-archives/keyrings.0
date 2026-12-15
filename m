Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324364;
	b=eM7UWtcPNZwhkzuRI8r97iHqS+w1Wp0+2EqYL9LaxVV768IvnJv45gTu1OoQ3oCPR7VN
	 N3EoaSSnNOOGcb3ju2YvQUwO0WXC4FNZ8EMvpKz4hoLYqTZVlG6lAhYU+CrM0yvJBZaT9
	 UqgWziIs8cGXm4glh1GyAwsrlIr1kC8XRE/Q57NJnVRgvoplZwEgxQJQwpvHkXmX8+oGJ
	 USl9W/o0I9gnG2FZZO/BsvAdaj3heipcSgVEXAFsvHMUei8pOttv1W4aLgJHqYYMaaEh5
	 cYiBdtodXzLl/5vKC0+fGx1UGiUZGazwnuw75/G4DqmKhcXl4WOAXNXyKDT9BOfs/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MXblX/lOngvla/AOutw3wqP8PusYRFiHsVttuaOnhM8=;
	b=R84uI8i6JgAvOajS1xzveCENKkLi1GnHrJ7hbCaPsNNfD/ud/933oVuiw5f9qtpDOSVK
	 KuPGFwMGxBaAVH1+FESDVnyH4i0mVklnSDd5iDsx3X5jvWHdFx/E0wl7pyG+1qNfMNrAN
	 f1ObglTfrTUVgVOlLURYLkocmNafnXQvMJflTRBjP4M/84+xtiapC2T5ypVSNLh9wSTAN
	 WO4GK45GPwrl/MZUXZt5UlIm8t3TDTy5O0K6hEqG1SrjxWzFmjJCKAM+QQWvVt7PHJXFW
	 6xiOelJfotAujC152tQqcy+MVjZB5k3r7hcxJWGg95Vcm9SIYcKlQtR3pQ6Md5sgFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UjltuELU;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00407606A689;
	Tue, 15 Dec 2026 08:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00407606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UjltuELU
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UIWO3625168;
	Tue, 15 Dec 2026 08:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=MXblX/lOngvla/AOu
	tw3wqP8PusYRFiHsVttuaOnhM8=; b=UjltuELUqo5sdXIpGZPdEet95UD8DEaoa
	QImK47nyptsVgfyOQkp2vcbktjIiDjhxFEtYqL0qF12liiJdoYV6cMAQGdxrfP2m
	QQRTwW/ql/EM2QwGMTyPzerIQhMBVGs43ohdOpSoTShwkSZo46NY1t93eUhREoDQ
	7ucbPbe51N/ONsqOEKbQ2Vuy0QtDYY9qxr9Uz5W/BKcGd2TCrKeTzQ8aQ8qf8ziC
	Xutc4qtCj7INt74n2iv34ySMDBTuSgO09RE13kgQctz+WpWk7IGTBM/h3tQs3uwk
	QnkhbZg9Az1TU5ruTp5Vz+kNLYim023sLjD9jyCfKX0PiXEafOqYQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpjtsr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:50 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8P5sF740318;
	Tue, 15 Dec 2026 08:45:49 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtggeh7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:49 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8jmhK29491750
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:45:48 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7B9D75805A;
	Tue, 15 Dec 2026 08:45:48 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 585EA5805C;
	Tue, 15 Dec 2026 08:45:42 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.122.238])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:45:41 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v7 3/9] keys/trusted_keys: clear sensitive PKWM buffers
Date: Tue, 15 Dec 2026 14:15:10 +0530
Message-ID: <20261215084516.445037-4-ssrish@linux.ibm.com>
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
X-Proofpoint-GUID: bfF5SIh8vDISxWoDwIYgg3r0JBdc-gSs
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b20fe3e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=0K-bQ7w7VnYq07X3RDEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX9Xj34iYd5j9C
 WGUfXk2o0MV+UQR/nf3mSsLjg/lhO5RzinoJmqBHZJhMkhk5bwj3HY3/GUj72rHL2Y3f38xt2Hk
 wwGYbk9/oUe5Z+X1o+Dc9Dq+jrtsk4E=
X-Proofpoint-ORIG-GUID: oHup3NmmW5vaenA-hjwYa_8hQX7s_Fn4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX3RqWtEwNCdjQ
 qzpCb0zvEMiDN17n+St6Gx6KbMu2uL11cT6/04C72k88Vv3oKR1wUfFJhdy0B75qN/TVWN0wgEi
 qAGnBjkwEuZydOkhbFvQcgElz9Di3H5vZiJxmES5b5Gb0ixtqMyHwIb6mEvjV1PCx5EnPYy2t5S
 QWthLbWsQhzIgrjmccXcpkdXvNAYNLrisqn0T3DqinASRWJQO5t8Tp08fU7ibrgqP0wqM65p8V7
 W51bDTCSxIePlnqfM9DRYBkpR6uXlzrlKyFYlttgn+780d6ZGxBhiZAPDabTxOumb+GMPn4im4Q
 gzXPkaWPqC66ntfr9EcCsS1k1I0HiyKG7qb9D8DlUBz/xZSetfN0O+/HNuxsQMXy+8uoLexjaOS
 UnJmRszaZ2POpyyatgeqme6u6G48j9UmfZVr/Oqzz1LCW8UG1JbWTBVxCNapwZ51QKaVeiJjTF1
 UHUvBOKmHWXPWG8S6qA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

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

