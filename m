Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346100;
	b=rkjmPDmbsJ9JQo4KMDSJTYEkfg6UTSdngB1wW/xWP+y/D/xZK8fiFFw0HbqRyk7TEemk
	 9fQD1L4n0Ccp0exsliqkFSPYJSfpSfJP1139CyuD5uFuHcDtPWaizNN7Q0r3Pbz+pc1I5
	 FKfbpKdeEYCwmKbW9bZpTNuVOmGrzmmwYj3NaovoFQIRNngK0mcozQle6tt2hS0Ooww7C
	 RfVZhoCYUtsrC5hTCaNASe4qcYgz+HHDyzrou8k8baaUvnEdaJ2CFUlNEvl2nNF73e9iv
	 uSnMW1GedD6tTFYGPBzZC9e/zoWfdYhDlO0gRJokdXAbT8fXzqcvLIu+WwPclWHLwRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8GQGDLmKmrtuMqJX/xA9BHz9de/ekhGTCzjuWWp2d9w=;
	b=uA/C/vnQxvfS67lajcpQD05/EjgYUkAnrgLXN9H5+nF8AgSM7ukNY5W/8C5tD3h0+XHB
	 RuPXfj1HJ58Se957wjDFC/Q1CE1FjgTGIgiU6wV6omWPwoX//SCZ05VGtuMsjJBMvrOD9
	 0+9CJ/HxVOVVICapRrwrGnSoPa9/3nbukI+7J2tnM1TDft4YPixQlz+ZUovtic6T7I4kt
	 bBNUVRkoPcgQN4eZV+TMPP7FZlbwci+0sZvwl351PfhpJsDAAk8Pt8PUgVUft/ZNBTj+u
	 KbD3lj+aG3t0wgcVEua6GYxKUjNBesxaYoUDAkcs3rfKpFDYM/ro0tUObNSAMOcE3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QK35bcmP;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14809606A321;
	Tue, 15 Dec 2026 14:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14809606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QK35bcmP
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0cL6607832;
	Tue, 15 Dec 2026 14:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=8GQGDL
	mKmrtuMqJX/xA9BHz9de/ekhGTCzjuWWp2d9w=; b=QK35bcmPTccloIU5xRpGxh
	A+hx9BFqTXxIHQQ52lO2+4r107rBeEMpftmiTVVz5Cu/jyzQ3Wz+8GBV+URFvluh
	VEojL4d9xO94l9hpGO0UT8dbTxxVnp9PRIp20FYKAIa1L/YmoQ5OCE7qmpzNzBab
	kEeaZSn2SLUGTsxuTzRq4bzwrlX2XHrQgp1eIrPI5to151XYJl8LDQXdQtVESQGe
	ekeCjg3Hcd3yNIrh6tp7Y6wDEUjZngtrxcQy/K2Gn+nJe8jDfhhGAMPB414aEDor
	3ASkcZwRXgnGEZGzFjwrIvfcxcYAHn0mcF9RgTsfNJlJUIUybxta1TicxNwVGzGA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbfb1u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:48:16 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4JTo3958439;
	Tue, 15 Dec 2026 14:48:16 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k30y2f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 14:48:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFElL7Z23003792
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 14:47:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 97E6A58063;
	Tue, 15 Dec 2026 14:48:15 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C96025805E;
	Tue, 15 Dec 2026 14:48:14 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.56.121])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 14:48:14 +0000 (GMT)
Message-ID: <50f7ba733502b3541753216768b894be13976c74.camel@linux.ibm.com>
Subject: Re: [PATCH] integrity: ignore non-volatile MokListRT and
 MokListXRT variables
From: Mimi Zohar <zohar@linux.ibm.com>
To: =?ISO-8859-1?Q?=D6zg=FCn_K=FCltekin?= <ozgunkultekin@gmail.com>,
        Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-integrity@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <CAP2AQ-DuijHebgOkODLTxxqj-0ZTaA=fyi9VPBqS44bHxvkfGw@mail.gmail.com>
References: 
	<CAP2AQ-DuijHebgOkODLTxxqj-0ZTaA=fyi9VPBqS44bHxvkfGw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 09:47:41 -0500
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: mPVd7Op011ROYnnfceSQ0up6SiibUR8F
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b215331 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=UcIPNWw2L-B5ROmWE6MA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX0jgviCoQtD5N
 rt9Gtq5J6hDJLlVI+4d0mhFkWQ5wxCpsAFKY0kJ0FezKZ7jDfbQoGBWHL4US1cE50kcGZCnlOp0
 4wZi75ZCTe+iizR2i7Ra5IJ9U1eWt9OFng2SJP76QYxsUwoDqui/gAurSBMKk7SnpUoGE5m0F5U
 7GRpRRBefncdajfjRPelnqV4PfHn12gpMienW6R7XUkDwJFErnDebUo7URM1ZABie8JFYmgdG8R
 OZO4fZFWFNfEhEgwNBJmo677acAKS4+stVJMubnf2xvjU6fhqFDY2dMGEn7FAHLzzMd3EE53CJg
 +uPdZiZXr6ED61zkJO1vC86KeFneNFqfb3eF0rQOOf0OI7clUwMUOd9B5t5O/rnOEjBF3BsW/Rd
 hCYx/EfxOFsDe1SkUuLgKFIf+0iu9fCgmAxdejsI6HBAKM2EYWzkJ0TYnsqwy6riQAJv9Y3Z3VF
 1ul45r9PsCt8WQRXtyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX9gJcdcPI607/
 nMIJYKcyYOW7WS9HZqqBn+WwCPlqQyWyAn804pdy8g0hSs0GVJ2vOsz5pkJd+a85LDYsgc8mO0A
 KJVvCUDhRKRv15BwEqqGgF9Oa7SbLUc=
X-Proofpoint-GUID: _yY0hyZBW09dWlnsmmdFxXwaEgvWHN_2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150057

Hi =C3=96zg=C3=BCn,

The patch description needs to be briefer, re-written.  If the following wo=
rks
for you, I'll update the patch description.

shim creates MokListRT and MokListXRT at boot as volatile mirrors of its ow=
n MOK
variables, so they never carry EFI_VARIABLE_NON_VOLATILE. Since a non-volat=
ile
variable persists across reboots, it could be used to inject certificates.

Request the variable attributes from efi.get_variable() in get_cert_list() =
and
add a volatile_only parameter. When it is set, refuse any variable that has
EFI_VARIABLE_NON_VOLATILE. Set it for MokListRT and MokListXRT.

db and dbx are authenticated variables and are not affected, so they pass f=
alse.

Fixes: 15ea0e1e3e18 ("efi: Import certificates from UEFI Secure Boot")

thanks!

Mimi
