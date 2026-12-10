Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932080;
	b=tztshjRmWotxJdNJ7+iNKHl8iOfdsreWNPH0Ylv125t7Ew9qay5VlS21Oe+PSj0wK9MK
	 yiurq8RDPggFnoNqJXQJf3lENhyn4EwquqlXTujdQFw221pl0rsZshxsz6W4UWAHHMZpq
	 iZiPg5Z1q56817Lc3GDZ6BcvWUKoIwzskE/mIAJ2VsdJclEW5fvY5QvtLHPf2CQkCBjnd
	 2Z5Cc3C9RQjyKOLYkatsmYwLkJbPqSQHts5WOiVASSH+hLoa2noA++LF3yJH8oSfwCOyM
	 DIn6u2dlvF6gGZ1545/d6o9UCUoX3QeTJW6ilfk81p+y0Ts6PTiRXFgQ5BY+5tG5chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=Deofs/ehpgQ9V3fFmJJaWzFcl8cM55VoevOvkWyQwBA=;
	b=lSwSM8IvS2vFBCzdjCbRyawlQlm0sRuPRJ5cDwpdgHlU6FQuYmh+0XhvPXjzaynr6wiA
	 A/4COzQ7/PiB2nafoDNILOLJjghTgDB4RMOuxC4goXPm1/U0bFQ4b+qFEmpEbOeV6iMjf
	 5Duy2V8r49d++6ewa5nmVCnvMdksJGbO+a2AO4azsx1mxIoi6FzGfHSJMVh5ueKhTnovq
	 iCQWGYLg8Rnm+oYKnd99OZd9Qo8QqgHn/wx5QvVZ8Hawtgbv9YP4XIwvmYYHVH4ege3Ht
	 T5EezY+NcT8u+iappji2FER5guYhYhZA4/GDMWDToF50zRx9BOEaNdO3BYKQJuPybKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=JUhX4GkY;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD03606A31D
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 19:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=JUhX4GkY
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnsdm311745
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 11:47:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Deofs/ehpgQ9V3fFmJJaWzFcl8cM55VoevOvk
	WyQwBA=; b=JUhX4GkYG/Kn9EahxNeOourQdBXJ83JKJGNtVGskAz5JWncY1RM90
	ZoGz8Y11KEg9tVL56aIsnY/3coaRDI7856NSNbGdDBcBNe8ahsIO/DyLlp1AvPcp
	eDem2XaipKcJWxqyFG7N46X40XCOhNEo9AF7ybZ9MzP5JCiAPrqIc9OqyG04/dMm
	0sHlHmHcMfrbmO92wQRXPidVAjBWNOh5N6cQhHcnwmfmCW5YJ6BZwsmFeP6XwK4R
	U0lCylpeTMJ3znW5Wn9tlTCxF7yXudegErB2f2er7bQsTKzNHsvIl+wWm2uLqkQi
	Dyz63L1SbSrU+DFb/dTuqlwMMn9xbhHfw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfsq53y2k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 11:47:59 -0800 (PST)
Received: from twshared26121.54.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:47:57 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 39082315B85AB; Thu, 10 Dec 2026 11:47:52 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>,
        <dhowells@redhat.com>, <jarkko@kernel.org>,
        <linux-crypto@vger.kernel.org>, <keyrings@vger.kernel.org>
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys used by hashes
Message-ID: <20261210194311.661e55a42425@meta.com>
In-Reply-To: <20261210184259.GB1623288@google.com>
References: <20261210160103.2981813-1-jamesburton@meta.com> <20261210160103.2981813-2-jamesburton@meta.com> <sashiko-outbox-261588@kernel.org> <20261210184259.GB1623288@google.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 11:47:52 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OCBTYWx0ZWRfXy6vgUIO+K8KM
 V6rNsU9VKQfvh7W/aqqDNdRgHfiB2hh0RBfdgiaXvWQeUX0+YVUY4sdIu9ZxtfGpauKaG3wv8m0
 5xI2tCIwpY71vqCJ1p+hCPfEQ2b95S0=
X-Proofpoint-GUID: OlTOeSYslTJxhuGbh_OFF4pOmjy54KIY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OCBTYWx0ZWRfX6/Z9CweR4n8D
 107pki2BypRMTVSAN7R2/XRht0mno5hgR7OVsEa64ex+MRUhia5eMdMe1Bt65Y2uDUV8KtJpRck
 xjhI04I7jYdegm1GoLcN05/62ama8mKSawsalNMBFfWp3rznTT4S5Pt6u0QjNr5aVhaeHgOJkFi
 vxv/H2mGRk+dwEczGjw6xMZxTQ7M8dbmxyz3+7HuCM+rs2Xxj4V9iJkA/jcU3R8ITDacgF5hvW6
 /KXf8ZUrjaZRBuTPrz+WGUHdyI7T3oAPBuq0EqI/9qOzkXw6rkBHKfcFC1C78Q8DuxBqn6gx8gW
 ztIj3VgFP7t5xB9Cz980vdIG2so4eqyIk/dzguwm1l2GQgLe+Erx4RQSd0O9dUHgczj1iUh6NLf
 G1jlVOjX5gAh+p4JjwEPLJUYSTl1VHAjJfXbhJ2OyGdsnZEOix1BRlCtfStrZ/bFcQVztF1NCPG
 Lf4n+RbN1uSREGzXkng==
X-Authority-Analysis: v=2.4 cv=SZdi5fRu c=1 sm=1 tr=0 ts=6b1b01ef cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22 a=hZjQvwyPohazqehSUAwA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: OlTOeSYslTJxhuGbh_OFF4pOmjy54KIY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Thanks for the 2019 pointer; this is the same hole, found again from
the outside, with a reproducer this time.

Agreed. A logon key carries no usage restriction, so any algorithm the
caller names can use it, and the hash-socket rule in v2 was aimed at
the wrong layer. I am dropping it. The practical exposure is on the
LTS branches, where ghash is still a shash and there is no allowlist:
a Search-only user or logon key gives its 16 bytes back directly.

Unless you or Herbert would rather do it, I will prepare the
af_alg_restrict backport, 6.12.y first, then 6.6.y and 6.1.y where it
applies. I will test it in the same guests and send it to stable
citing 2f204fe718f5 ("crypto: af_alg - Add af_alg_restrict sysctl,
defaulting to 1") and 68554337b4aa ("crypto: af_alg - Stop after
finding name in allowlist").

Would you prefer a narrower stable-only change instead of the full
sysctl and allowlist? If so, I will do that.

James Burton

