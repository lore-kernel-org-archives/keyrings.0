Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324372;
	b=etD5rNKMFccBtkhwlehz0pShYG57Ly/bN+ph4Smf1BXXggy5A1WikoRgrxQp9AB7XFS3
	 a5+hh0IbQAHweizTlDgzkGCIUMRkU+V+CtKqjkkZhsuCawWsuJgiLQNs48zoLj6Sj6ehZ
	 Vqb0ertgcy1jQRvT67zqgBJYetFurCzGdjTeiuZxWh983fNzz7dAf8zQGfLAZj3baM2FF
	 LE69wpYs7X2WHGAM9CYzjcm6ykAo6yRVJ4pBUH9pAjRE3SJ0kWxY2MtvTRuOyVfX1lc9+
	 11f7XrmLEAXYo7Vlv+OsL1BwN6t6B02DOKYHxmiT8hvfqw+iO7za3LpakP7KNU1LcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/hnks2Ets6LQrlNreJOXD9x3/OVja4lbCdGHJYgR2hY=;
	b=Ko7p4rMQiJHSIl/WDAxRtsdcSnunc9s+kLlr763+sfkha+k3j9PHyCD1uw/COw0guJ5D
	 SfOUjM4Tw3Li/x7FaPvYzsV7R6KBC6k/+Y+LARzJbCtHxK0zRaw6b2JUUNVBAYR33sQO+
	 iS3cG2GkQ3C70hQhkkbKgs3g0jdSBt6zXaf5hqN2be9PRuquQrFzDGyuYlKwNVAovxLr8
	 6RbDty7hGFXgzorZhoIMHvgaubq7ODneH9Gw7mltLtpZDv18pQMAFCFvB2tlLJcywdd3z
	 EN6TGrry4+xAx6GNKuGnZIOC1JT7AD++qmk6Ot1rUPy/TSgNp6XktySU4TBmUHUWf1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aeX4o11v;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411F1606A334;
	Tue, 15 Dec 2026 08:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411F1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aeX4o11v
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UBdC1815579;
	Tue, 15 Dec 2026 08:45:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/hnks2Ets6LQrlNre
	JOXD9x3/OVja4lbCdGHJYgR2hY=; b=aeX4o11vjCwo9JsFZJ0XAQAqQt9PewFIh
	BTF5au/HJphis23nGmFQCtPUyOWAHAliAp68X/1yKBaX0lCvOEqMXxOM86hd1eul
	cqHzRw2Pu5RXsWouSrML5VZwnz/wH+oSnM72CcsiAwoMskCsNPtFcEIjdKyhZfgt
	8wMKmaXyEIC6ybUP2xRbz93t9B3aJWOYbJKJoBxWDqPz7KaAY9N7mcw0PMqkOVWP
	tv5hn80SRlp7TTxTmmhrUwsunCNGORwWcgOYbvtjHGjHgxv9owBvbBHaOJX77TxU
	s9o32JasayBGxQsNxbTTqgOZUM2vuzrq1UgIJBJGm01sLKiTHIxTg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemebsd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8Ovxw3317796;
	Tue, 15 Dec 2026 08:45:57 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjrng7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 08:45:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF8juWk13370102
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:45:56 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1459558060;
	Tue, 15 Dec 2026 08:45:56 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 09CC358051;
	Tue, 15 Dec 2026 08:45:50 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.122.238])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 08:45:49 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v7 4/9] pseries/plpks: fix double conversion of write and remove flush errors
Date: Tue, 15 Dec 2026 14:15:11 +0530
Message-ID: <20261215084516.445037-5-ssrish@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX1OrkSKDFwwcY
 Gehqniv9U4NzE/Bk90E8/+vWvUa0fWfvot+jSTrr65JwMefJE63q2u/Og5vjsfW+0tMMt+YvCXs
 3ur/JQDAQJ6pyoEzVy3IuQcNNR9lCDc=
X-Proofpoint-GUID: du_RSSNeYp1IvRvqBJ4wLR0I8vTOT2Rx
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b20fe47 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=sSQUMTUHIeIGjBFKCPwA:9
X-Proofpoint-ORIG-GUID: npTD7wWhngg6CtBI__LYylDVyS82NSY1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX+uOEun5ptmDP
 bpZD5JdXY9Yh36BuywgNGJav40jKeTu2A4g1LqLioc8DSeuJk2pfxd2khODFeYVAmOvq7ZAO372
 8pw9H+D1i0clZFDtL3kooExWNXiMG10prX1WgfvLpiFEs9jLkMg+Qwda51X+eKuUtD4jgIynWF4
 kLRaHwrQtF38gAouB5jb7xjAzmfL9TT/MQPYfYZSAgkllE9OlgowDAuzX/IfOWOxs0LipOGzBje
 n8PM9qdrXX0o+jDqTHT5xu71Cikb4G3hKUWHl2nr0SGz/YhzW/7UeiOyZ7mFCyZ6VYI3ZtKcP5L
 L8TNGjDYytuJEkIh4Ffzqryj9wtuYWG1kM3T5ctAfytXShm2Vif5DZkeGUNOFV8T9cWaqbQohHK
 AiEwS1hdRlBJYxC+FFihNnS/3SkXPTlP+J5cQ61uR3HnCeLTTCrDl+1mNNgFV6wWbVxg/3d8INj
 YQCIzKoGEZAdTzFpHUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

plpks_confirm_object_flushed() returns zero or a negative Linux errno.
However, plpks_write_var() and plpks_remove_var() pass this return value
through pseries_status_to_err(), which treats it as a raw hypervisor status
and converts it again.

Convert only errors returned by the write and remove HCALLs, and propagate
errors from plpks_confirm_object_flushed() unchanged.

Fixes: 2454a7af0f2a ("powerpc/pseries: define driver for Platform KeyStore")
Cc: stable@vger.kernel.org # 6.0
Signed-off-by: Srish Srinivasan <ssrish@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/plpks.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/plpks.c b/arch/powerpc/platforms/pseries/plpks.c
index 240cd5632446..110251914b51 100644
--- a/arch/powerpc/platforms/pseries/plpks.c
+++ b/arch/powerpc/platforms/pseries/plpks.c
@@ -714,6 +714,7 @@ int plpks_signed_update_var(struct plpks_var *var, u64 flags)
  * -ENOMEM	if unable to store the requested object in the space available
  * -EBUSY	if unable to handle the request
  * -EEXIST	if the object label already exists
+ * -ETIMEDOUT	if the object was not flushed to storage in time
  *
  * Returns: On success 0 is returned, a negative errno if not.
  */
@@ -750,8 +751,9 @@ int plpks_write_var(struct plpks_var var)
 
 	if (!rc)
 		rc = plpks_confirm_object_flushed(label, auth);
+	else
+		rc = pseries_status_to_err(rc);
 
-	rc = pseries_status_to_err(rc);
 	kfree(label);
 out:
 	kfree_sensitive(auth);
@@ -780,6 +782,7 @@ int plpks_write_var(struct plpks_var var)
  * -EPERM	if access is denied
  * -ENOENT	if the requested object was not found
  * -EBUSY	if unable to handle the request
+ * -ETIMEDOUT	if the object was not flushed to storage in time
  *
  * Returns: On success 0 is returned, a negative errno if not.
  */
@@ -808,8 +811,9 @@ int plpks_remove_var(char *component, u8 varos, struct plpks_var_name vname)
 
 	if (!rc)
 		rc = plpks_confirm_object_flushed(label, auth);
+	else
+		rc = pseries_status_to_err(rc);
 
-	rc = pseries_status_to_err(rc);
 	kfree(label);
 out:
 	kfree_sensitive(auth);
-- 
2.52.1

