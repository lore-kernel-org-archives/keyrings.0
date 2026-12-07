Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681468;
	b=dMV1oSBM5PBXDLZwhmeySUAa6F2OIdLKx3qjVgwa4IlZY9HRXtLQLEttl76GYAkETxgT
	 UmaOn9DOjgGOezSS7WcGX+/h+HFRyfTEbxNrj7DU9l2MpNXtSxxBs5BqMZJrxYs8d0wGJ
	 wef58mtsRjHphchz+1djXf9kV5LL2mdLh2RxX70phCaMS7x1lK4m1esUS6JmjcwSwFFZF
	 gwuhHu4hqiWeDIMXJ2lvlr1tnlHVajeka1sNIU8+aToyFFCsZK+yfBUNIyvVGkeQ09jzY
	 K7DlRFF8BcYiqZtPsz0NizCr+Xz1WLh6/AawA799wW23tuFPnRNW4yxTtm4TF523Eew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681468;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:Cc:From:To:Subject:References:In-Reply-To:
	 X-Scanned-By;
	bh=t/rJqN+p0qFV6U+oEUUmiR5K4NQmL336PLIbddGrt8Q=;
	b=Bo9zyPR4rG1vnffjauQIczcWVIxepLRvUb5B3cmLOeKSEH/UdRuhDMNCfdfVkr7puUD2
	 bopwVNL8Id+Y9BWA2K642M4EYaq5Ov/mwVZ/VJPiS+2L7Ldlu8jK6hB1gtEXmsEtPZuds
	 dDeUBbn5aNrVvv5BMSbMA4/xbTwfKdaqbN/VGPztwppqHzQtRXspg1InHEqpYwmbTsj0c
	 ilmHYM6BgBVXe2VQGAfeBCuQBITTkkMPqQyEZgsanv271M/Ajl4qCHuACg1agzeutJvhN
	 11ZYtU3RjBYqRLlceov3kfSQa0H5nZmlp4pj8Kl7zuegk45K0RZW0hdBGS5jw8C1oTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M3fSPubp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A07606A32D
	for <keyrings@vger.kernel.org>; Mon,  7 Dec 2026 22:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A07606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M3fSPubp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796681466;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=t/rJqN+p0qFV6U+oEUUmiR5K4NQmL336PLIbddGrt8Q=;
	b=M3fSPubpRVgAW1vqfxAfomp27MNabl/dd1WdnG5axAtgMl5E8inoc0RTXuE1RVMZxDB/RX
	KNpVoSFioxTcojcYJ8oXTukowsnqKLJKrkNTyczh8sve8BUi4xpDK7TA7wOhGxJ0R8ClVR
	4Okq+g5ydFq406saytWe6NFXo5+fiaQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-445-A6LA0a8aNoi0v_CBaiYSsg-1; Mon,
 7 Dec 2026 22:11:02 +0000
X-MC-Unique: A6LA0a8aNoi0v_CBaiYSsg-1
X-Mimecast-MFC-AGG-ID: A6LA0a8aNoi0v_CBaiYSsg_1796681461
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B872A180266E;
	Mon,  7 Dec 2026 22:11:00 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 126AE1801416;
	Mon,  7 Dec 2026 22:10:59 +0000 (UTC)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=6089113510fcb7242ac1248b8ef5f6ca1e3131b9a8951bcbf46f97e58d87;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 19:10:58 -0300
Message-Id: <DNEUF7HXDZER.3QSPPXFW23GQA@redhat.com>
Cc: <linux-kernel@vger.kernel.org>, <keyrings@vger.kernel.org>,
 <roberto.sassu@huawei.com>, <dhowells@redhat.com>, <bauerman@linux.ibm.com>
From: "Bruno Meneguele" <bmeneg@redhat.com>
To: "Mimi Zohar" <zohar@linux.ibm.com>, <linux-integrity@vger.kernel.org>
Subject: Re: [RFC PATCH 7/8] ima: define the ima-modsigv2 template
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-8-bmeneg@redhat.com>
 <8a853bb8c62803c7c6c2f763ebaa4af4f53bb13a.camel@linux.ibm.com>
In-Reply-To: <8a853bb8c62803c7c6c2f763ebaa4af4f53bb13a.camel@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

--6089113510fcb7242ac1248b8ef5f6ca1e3131b9a8951bcbf46f97e58d87
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Mon Dec 7, 2026 at 12:04 PM -03, Mimi Zohar wrote:
> Hi Bruno,
>
> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
>> Add the "ima-modsigv2" template with the following format:
>>
>> 	d-ngv2|n-ng|sig|d-modsig-list|modsig
>>
>> the counterpart of ima-modsig with support for multiple appended signatu=
res
>> that records the content digest for every signer instead of just one. Th=
e
>> existing ima-modsig template and its 'd-modsig' field are left unchanged=
.
>>
>> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
>
> The first field also changes from d-ng to d-ngv2.  Please mention that in=
 the
> description.
>

Ack. Will do on v2.

> thanks,
>
> Mimi





--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--6089113510fcb7242ac1248b8ef5f6ca1e3131b9a8951bcbf46f97e58d87
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsXLvISHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJD/RYIAKWNagwz/lVNoqcjQhqaHrCewOrcwRfQ
wLf68NWOEpIh+wSWY8tjSzlbKO0KSOOx4nhjRdlPJXcu61xJCWMHB74QV2jc38vZ
ZXSFFFEg0geGKK3nQhgD1JWQCXJs1FHppfnncibz8TRjjmGKetBlNST5Wk8ik1UL
mUBCzyHM29k6ovLm6Flan+s9qhr4mZXzDgQvVQHnbTKeeNaHDfrBC1MSATAXURT8
GPLFr/t8KlWoAizRWy1H1Kx8dWIovHRfyiDJhH/PKuF44eQPmtM7oWY4oz63ldmV
JsAqgT8zWWyEs166ZxO/2VjUitbC8QtPL+k0YWlC0XOOl6LDeTokpvM=
=+tde
-----END PGP SIGNATURE-----

--6089113510fcb7242ac1248b8ef5f6ca1e3131b9a8951bcbf46f97e58d87--

