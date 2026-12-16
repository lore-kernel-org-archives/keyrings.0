Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418275;
	b=WoY3Ca3WHhRTZcoXDHCwgqKipD07yNPHqpxpMloob1NxQcUnlgGtG8GK1Hc7n7YlSLQZ
	 gtSROHME1Pz10d0g861ULMvnlVWajWrr3vTaicf/QWktfehvB5BcKeHUj0kOrzXqu1Dze
	 LXR+QCiqqBFXbZ6flcIRU8sv+22QKvUw89PpHi2hkZ0mGw5Qz4u7ocT9Z8812pykaxf9A
	 xf70is36myXH5aS6or0xW7e/HAZaH8JvQyB98PFHuopnvN+WxxuX+lRdSKJGsGWaPJJR4
	 Ou60RJxo/zbw4DLPn8h2HllTSypiueQDdnqDMoj1l2t+l5quOF3dEyBS2HofN8h0Exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/hnks2Ets6LQrlNreJOXD9x3/OVja4lbCdGHJYgR2hY=;
	b=uXHa1dBw2eb3Lm0N+tqsOp7LjyTkD93gictdJpXFb3QrQdQ7KKGVZsIKQMC4vpXKEO7s
	 R7qgJWthM24zc5G4wSSP8f6H8N2Fy64X0OgXR2cVCgHu3ipCKblzUX83CQ1TDCUKfKc07
	 Qk8JPz8LmgO9CoHEzIOPUKjyZaFhXJmC8QuV79BGY67ArUC7Ys/sn0AAyxsZBU0Uux2Fl
	 EUueuviw7Hk0Al4So/zjocrXLBlP31dJjk9xNS3UEwC/pn6jSmJNyW3KM4Z23QCsh2RNr
	 LfJ2gCoEEIzuWXmvBn9Qk5OkUIIZXo1ljegc6/jscO72tGJ5ba2UVsVTCggmkUJQKSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X5BkFd1O;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743BA606A320;
	Wed, 16 Dec 2026 10:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=X5BkFd1O
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8U9s93332484;
	Wed, 16 Dec 2026 10:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/hnks2Ets6LQrlNre
	JOXD9x3/OVja4lbCdGHJYgR2hY=; b=X5BkFd1Oww22F9/LIgY+PPeJ40VNmEbhA
	Z/R3QUneC6F5HGjOzUenbdEHpDEqsVsjImba2oUlLjKPe/COlWjHqrhD4Qt/F/oU
	zlG20AskFBEzdhB1PVSIWcE1hSDphBIs2r03jDCjnc6uC9ghPDk4ICcOJ0V0NEnF
	UGiGSUnGYxzfA8PCyAmUsS8J4YCSGDnhlaUAbJiW5/8RJWtxnsbiKmjdlc00XZFi
	h4JKetsPG4j5Gp6Yc3PaEJ3gQGhCjVIaXtoj0IexgAtL+u1vllMggiDLXr+QJIfK
	RxdwL2UzCTRr0EpLVf2+TpkRGRiZi7YtbP/wVg5+Xou80QTlj60IQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpsutg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:51:01 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8JHH42672944;
	Wed, 16 Dec 2026 10:51:00 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcbad3f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:51:00 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGAoxtK31720090
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 10:50:59 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A22895805D;
	Wed, 16 Dec 2026 10:50:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 75C6058063;
	Wed, 16 Dec 2026 10:50:53 +0000 (GMT)
Received: from li-fc74f8cc-3279-11b2-a85c-ef5828687581.ibm.com (unknown [9.67.109.149])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 10:50:53 +0000 (GMT)
From: Srish Srinivasan <ssrish@linux.ibm.com>
To: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
        linuxppc-dev@lists.ozlabs.org
Cc: maddy@linux.ibm.com, ritesh.list@gmail.com, sshegde@linux.ibm.com,
        mpe@ellerman.id.au, npiggin@gmail.com, christophe.leroy@csgroup.eu,
        James.Bottomley@HansenPartnership.com, jarkko@kernel.org,
        zohar@linux.ibm.com, linux-kernel@vger.kernel.org,
        linux-security-module@vger.kernel.org, nayna@linux.ibm.com,
        rnsastry@linux.ibm.com, ssrish@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v8 4/9] pseries/plpks: fix double conversion of write and remove flush errors
Date: Wed, 16 Dec 2026 16:20:14 +0530
Message-ID: <20261216105019.981823-5-ssrish@linux.ibm.com>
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
X-Proofpoint-GUID: XYFprD1Eik6Ya6LjNn3C8LuW76teKpWO
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b226d15 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=sSQUMTUHIeIGjBFKCPwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX7ZKJtKZ6B2zj
 Gv73mYuH25lj1LVj5SHoTadzrbLwT2ufnOu6UAzwcfArVB0fohXX5mVCPnAHHMwO7ANUnPGSOo5
 q+ISdoOrFdKnqHlm7lQUYYZgXtU9pCk=
X-Proofpoint-ORIG-GUID: 27WtYf4ux0znswLNmAPTBS4CRKaI-_-o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX4UMnafascRYt
 XUBZYWbuup6fyfabDi1C2UBbXdaDTKJHQBcr2xBf4/PYO7c0OCKywczpXktzLH/uuzziZ+3suwp
 PEjNNeh+5tRZsLSxGP+zShhxmcCz5LhM7MZ9Ob9gtVCBgyDewS354YR/l085yAHgbj/f26tEvvX
 /10JwP+kEuqF2Pg3P51otwVgGcTZyyH9T4i6UgBFq9oDDhVFUJugl3NgYj2dNlkwn7k1+d9E8J9
 Oh/uxLc9F+xq+UQAEluLtOQ/RFHGFsEPMyWY564fg0AnlYq0DQlyBHTtwn9LeXc7Z4+uxedZbaK
 NGzciM/Xf0/TPSs/fLS3ERZUNHMcsEbZYDJh58opY9f0cnGlI9tNKSX3ry6GSV6HPI1Dzp3HWyB
 6gu+DLcdoVi81ECu3ZYijWVrqactYgh35aeIzULsth/2OxNwehu3BCxg472xRpTipFUftBVTSYY
 Kz5ebXf1tjhv4lCO3Pg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041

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

