Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921062;
	b=5H7XRkzUPFpDqGfF7GHeL9b6fugQfE/7tKWioUycYk+hpN3LPpzMnnpbO3cf7pUyQBEG
	 bDpo+z6lfyudrzLl7wQamLZlrQBYkyXSudCPXNUL9Hwh7JC4KZpzZ9JOFpdoA4jpTWuVD
	 1/ODaNuT8Bdb0bvCfks5Or/tRmFwydLIQ7LElTqFnnClP0lxLXO5UwTYpguHuDYiZ5s6Z
	 PV9vkPyG56+5Lko3V8Vd6B0vx9DZXxJfFpBD1ebq6J6ZI5A35mS6kh5mjAPXpZRC3iuRJ
	 1ye6X/MxZtKkJ/b74QEucMFGWspzvFegU7v/cjIEcFDww5dZCki1X2MVpsy/pu2Q2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Message-ID:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=q+LscFwYsPeuoFUNeUnu4WmYpTYLK2oCTde7sUWqr5w=;
	b=GlWH9/fgqm4w4f1OC0MpvBFmnKG899XRRQ5xWIJ8fNw6+Ckg9SSzt3H1AUb+V/3iFamf
	 34Yy7sk/1edT52HLOoswOiCYq6A2I5zOX2PhIXM40UEsRzMPm8Sn8rPFjenkAzBTeLbHA
	 YPye847gOKup2GsP+lXzERnj9AwZMs58VGnpFc7rLDaPyqqrfg++GY2hm/R/+X6D+Z4No
	 4NaLn7Pyt1o4srCND1o0HCawmJfTQ4+OCjVUp7VqJ1/QgrN4z4nBC5FCKZ78pn1gqJeIL
	 svMuY+uMNQyiMe9nn9w47we00m0gBqK6BX3aPlUstg5g6yXc7nLPYCR++WQ+zHCNLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mRdBA6PS;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDB5606A31D
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 16:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mRdBA6PS
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46v3X1020564
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:44:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=q+LscFwYsPeuoFUNeUnu4WmYpTYLK2oCTde7s
	UWqr5w=; b=mRdBA6PSSTkTZ6g3+YyhnawkMoAdOyu9ECL+InejuQxk8sA8wCwqa
	qJELk9g7p4di2669J7gK5daQwn7c2vSn1GYA8+IhX75AFD9wl8g9PtRpr+nz7eZF
	dCIMKzfpfv7VFwDEaXKVUAKB7AKfaSeVAueuxMcegKgJRTzp5mGjHcLeuGtDFrwu
	96QZVcnLjaAdadRNkhY6zXVekiYicaNQDOC/VmbCHq/OyDN0fH+/YFDXv7+LsW7U
	VfJI4Q7RFflfbGyTw4XOd8m50IRxK7KoTe1WRvCy3qeRFoPv6rpurxykQxfJWZlM
	DUrSwUKgRMbblMpAxj2QyfUKD/wm6JWdQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfmdskva1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 08:44:21 -0800 (PST)
Received: from twshared109544.02.prn6.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:44:19 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id E187B31511575; Thu, 10 Dec 2026 08:44:18 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: <dhowells@redhat.com>, <jarkko@kernel.org>
CC: <keyrings@vger.kernel.org>, <linux-security-module@vger.kernel.org>,
        <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 2/2] keys: Preserve active user key expiry across updates
In-Reply-To: <sashiko-outbox-261586@kernel.org>
References: <20261210155852.2962043-1-jamesburton@meta.com> <20261210155852.2962043-3-jamesburton@meta.com> <sashiko-outbox-261586@kernel.org>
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
Message-ID: <20261210164418.E187B31511575@devvm45918.cco0.facebook.com>
Date: Thu, 10 Dec 2026 08:44:18 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX0Qt/1fCacOVc
 orTgA8SHo3fToe/mTEIfiBAG8+TSYg8PAdXnnd3Krg8khO10f4QPnOlDaItYpL1BmyZt6v4lVV4
 YCxw5+yTRBcspRwjd1+4sFi2m8rdBwk=
X-Proofpoint-GUID: NnZs3goadJAIDPEu-rIUKRqxkQCaEJNk
X-Authority-Analysis: v=2.4 cv=RNkmjIi+ c=1 sm=1 tr=0 ts=6b1ad6e5 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22 a=T5_ncJVshO4VkMJkCeIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfXyNkZQtsFN7h2
 2Mc8/7vD0rY0JzYTHTu0uN4712L6ndd/5FVh6zEyc0rbSa0byshCo4aOjoJpRKBgRdamyGbHvl5
 cM5d7q9NYjFb2oBzEsr+VI1jr9RMt49S2PwFnGeuVWiauQXfGmYwNTRr10l+zG5K3vHtRwlXHkX
 nmrUw1vOTsh+BilMLGC1sv39dCGd6i5gQD7gwI7UdULoI8q63asulgsu3H/1Mx09wPw6ROqprIF
 gv/F5CcB94rkFQugLNxl9A1KhGy0r5bflcKrOWUnUEmwa/WgFqUyJlkr/AnzpND+9bcZ7ekMa3l
 MSICGKwpZ4bZihDlzchyPezcqJKcjD8+6NVhONsilJYLA0DUlp7DaYpYzK+BkNaPtNfutyrUb9y
 DP5ZeqBVpo/0JWZ4fUkHsgAF3c49Bl8S/0WKwTHt/WqhU6iwNoUQWNd1tkr6p1TlZODLKE3Evuf
 cJ7xY9YGwmWImFlnPyg==
X-Proofpoint-ORIG-GUID: NnZs3goadJAIDPEu-rIUKRqxkQCaEJNk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

The two documentation points are right. keyctl_update_key() looks the
key up with KEY_NEED_WRITE and no KEY_LOOKUP_PARTIAL, so it fails with
EKEYEXPIRED after expiry; only add_key() reaches an expired key during
key_gc_delay. My guest run showed exactly that, and the core.rst
sentence should have said so.

The two medium points matter more: together they show v2 serving two
contracts at once. The documented contract is that an expired key can
be updated back to a normal state. The one I meant to enforce is that
Write changes the payload and Setattr changes the lifetime. v2
preserved a live key's expiry but kept the documented revival, so a
Write-only holder can wait for expiry and resurrect the key
permanently through add_key(), and the boundary race does the same
through KEYCTL_UPDATE. Both defeat the separation the patch claims.

Two ways to make it coherent; I would like your view before a v3:

(a) Treat revival as a lifetime change: in key_update() and
    __key_update(), under key->sem, an expired key is updated back to a
    normal state only when the caller also holds Setattr; otherwise
    -EKEYEXPIRED. The same check under the semaphore closes the
    boundary race. A live finite key keeps its expiry across updates,
    as in v2. core.rst gains the Setattr condition in place of the
    sentence the review flagged.

(b) Keep today's behaviour as the contract: an update by a Write
    holder resets the expiry, as it has since 2.6.12. The finding is
    then a documentation matter, I drop the patch, and the reproducer
    records the behaviour rather than a bug.

James Burton

