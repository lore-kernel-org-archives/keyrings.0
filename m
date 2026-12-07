Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655909;
	b=FTZfXmut388MhVz2T5t4G9qxrvMi6yIZ2CMm3Q6a5dVIYx8FkiwqoMMpzWo0zb6Dag0/
	 QaIwdCGGEWyeaIDvTaN1Eo6QClCI5X2kSeZcUDDfAkjHbWo2/WJfriD1Z+WbvrsQGJ1ka
	 4Tzu7za1WBz6XAsS9alBX83Y7UseymoRUHJ/yU7BQjlkB9yZEEzbGl6gldRH+JKFC2DWb
	 0avce27ugchyj0RX2meZ5vlaT48K/e953nb0LDuf7dBbmTy659Od1svbsjbUVH9KUqzeK
	 eDooy/aUcnWLUlYuJD5vdji3gY69CRB2MDoSZnLgrxXhdNNL8yNivj2N1tLLiFZ9yDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5ihuaMiwFmudVH0wJv1ScBVKiFekkI8zbTmT/16QZFw=;
	b=JjqbqivljN3Cy3BSHxkADv8V72wIsTiEjdtmFSFHwVSNBkr3xA3n21HPTa620ihHWKXO
	 u+P56SKjK12PeFlhuem6n4UN9BygujKjzxAVf2uqydv8U1AAyhqnO42cFIoH9/VF74yA2
	 LkQ7c0SUKJXaqP1bpHqqverpbvCIDXKuLDQKZ5ECyoIat7bILpx73srBeZanW4lPvNsk2
	 wJ6MnkUHnlAzEavRqf1dw+ma0cqJGnnVYOlMhjPXtig2GqbwwJAPHph27w3dCuejv/0x7
	 Gs1Cvv8jq5mrr9fvgy2i0NIxc0aWFM7iaCmZ1+QlBQXNJ3qO2HVudH4qtWY/2XMrdaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QWP3hsRr;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF6B606A337;
	Mon,  7 Dec 2026 15:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF6B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QWP3hsRr
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUfZQ266659;
	Mon, 7 Dec 2026 15:04:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5ihuaM
	iwFmudVH0wJv1ScBVKiFekkI8zbTmT/16QZFw=; b=QWP3hsRr1hjdQqVgM9wLtw
	AbIw7ePnaTfV7k8lucvKEWHOlLWTK7sZpq4ZbqU31JoOJRuYNxjghZffs+JIj/Xx
	K7Ys1tZ+FsKIiaE73R5DtP/z63nOKhXI/uTX6oxsn6WUxCzLkfsM3X/xeD8ian4Q
	z7I6A0ra1E1aSDPM8yPqHLDJ4OP1YiPMxVwuP9qiohiIWu/lRSODKkg8BNHcyxuB
	/Z4f8a5VPQoWeSIuwOo3BTe0CszmJqcl93X6q1rGn3SB1p44K5lPrAXdMA4QgPF5
	zbYkSdAkWXUJy3x6RqXznc3AM3R7xZKw6osr1XzqfFykr+mvefssJBHCoYKMUSeg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qhff6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:04:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EEDAK3471717;
	Mon, 7 Dec 2026 15:04:55 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5nwj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:04:55 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F4s6j26084078
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:04:54 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B13CC58056;
	Mon,  7 Dec 2026 15:04:54 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EAC6F5803F;
	Mon,  7 Dec 2026 15:04:53 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.161.253])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:04:53 +0000 (GMT)
Message-ID: <8a853bb8c62803c7c6c2f763ebaa4af4f53bb13a.camel@linux.ibm.com>
Subject: Re: [RFC PATCH 7/8] ima: define the ima-modsigv2 template
From: Mimi Zohar <zohar@linux.ibm.com>
To: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
        roberto.sassu@huawei.com, dhowells@redhat.com, bauerman@linux.ibm.com
In-Reply-To: <20261127025912.1383750-8-bmeneg@redhat.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
	 <20261127025912.1383750-8-bmeneg@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:04:53 -0500
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 0ExUwHj6_xkWn_HSxPCVMfp9BN3y8e1x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX1HVjhYsuOUks
 WpuKUkR/ILSSIRR1sxG8P9b2j2bMEtGnEg7/UyGdmOGH4BS+rZLS8tweW6ImhfU+flRPAj5fldE
 WtG0wtOJ2Uynk2EC3WFOsZ0EAa0/hmoB9/w4kUWr9UUtw/FZpypWBXsTEoZf30FToOTunWWLwce
 /KbSezpTTmLNHMy7MpP1xeOF1JnfWi9dPbSosOHn82oci7LF/PBEwHBo0Dk5T0YHIjmcecbkNEg
 hli8KQ2U1CsGlI9qUQw1SeEh8VKzNnw02WWbus24tlbWJArDHNxzHxTNGq83Q9UWlkMfO60RIHP
 RO7+g7QQTDv4popFpLvT6nQG0TRcixBMjsGkHwYScZmtr77tWz2jufton/PiP9kV++Nr/L73KLT
 9IJbenT09ilpPVZgHEy043laH5JDuTs7lGiNUP1M3Tzrr72/EOlIkv8qdqsbOGG59KmJeA4Xasd
 Mti8PdMBarmcL39oRJw==
X-Proofpoint-ORIG-GUID: 0ExUwHj6_xkWn_HSxPCVMfp9BN3y8e1x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX/a2Yuo/n1W9x
 chtGOWtRuIgnyOz42ATAGmbe4aUFrkTgbQAi4nRkFbmB8LhYfF0gNujEkR3aLMtVd1m8kUaGmGc
 SnDP4+/A3jQXeUAIhJEHnx+fikrk9f8=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16cb18 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=20KFwNOVAAAA:8
 a=s8n_S0Gx9e8P7MJ5XqEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070049

Hi Bruno,

On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> Add the "ima-modsigv2" template with the following format:
>=20
> =09d-ngv2|n-ng|sig|d-modsig-list|modsig
>=20
> the counterpart of ima-modsig with support for multiple appended signatur=
es
> that records the content digest for every signer instead of just one. The
> existing ima-modsig template and its 'd-modsig' field are left unchanged.
>=20
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>

The first field also changes from d-ng to d-ngv2.  Please mention that in t=
he
description.

thanks,

Mimi
