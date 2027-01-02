Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886553;
	b=33s14J4+NFGlGNqSeV1+5/OxnHwceZYLo2VlqKmOLkRwWcyie+wwQ4yqYJVRhuqt/5F+
	 ygoTaezGEr5eCkGLHcp3kG7XB1pHimAEfBQBK5YA4mNVLUK8k4gf6W9AUOsuc6t+mhbpI
	 8JAltY7uUVcriDXzg/S8vNs30b0HOJJGBjcTf/tocIaXj5bD/CPSTpPln4G/fJzSgZ652
	 8DitfVpTdCWIKcYQd8nPEIQPqaaq3t/27p0RPKDTqmBMEiFRS4BPVjNhiqQLBpDvLieNG
	 ZKmVJJyH9LbuDTicBr75pWhsPtsvLqcEljS2//T9ksf3LBDzcBObvqbwQ11IFdx5tLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886553;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jSvchpQ/hOMbh/+BlpqbtVD9sWDGRZAUW1i0VdSzShg=;
	b=FoEV91DY9Hc2zutNrq7U27PJsqs1BLdKxpektocyjz2qw8v2iGqj+b+Lh5iqmw/knzYJ
	 JppMyL+9qfiK9jlOdAtHNJX4rqRZ2UVEo20vPa9lKdSkY2BNGAuTwJ1o4icOF/Rg816xp
	 i39++Wgrtex9geD5Bw3eESN8q/1dDRBe7ciD6Cy4blF+Tw6raATFd3cDvm+5OswZ+eqYW
	 oK80zw/vKNbGu0Qd7+1lJJUU7S1qB3lsraU49JMuUC1bCU8uQC0dqV17baXMPYC3enpEV
	 viouU3Y43s6+K6UXF3eWL5l0qHgwCA72WSEvwuWuSfFxRlVWH8vgdulXUHNMf77TKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bo48otTU;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC215606A684
	for <keyrings@vger.kernel.org>; Sat,  2 Jan 2027 10:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC215606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=bo48otTU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798886550; x=1799145750;
	bh=jSvchpQ/hOMbh/+BlpqbtVD9sWDGRZAUW1i0VdSzShg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=bo48otTUSFsxCt8oH3FTJu8J/UyuZEBWjvxmzCs106/kQCo++LpHlIoCM+BtEMlUU
	 TQN14tKImgGMwp25XvVYjhDxdr6tmR43JH/S1OKVUAqnkMy5MLVanHLa3RG24IQdHH
	 dtOpOUnojTr+bj2B/riY0NzIGYWKyuGhpHobnBhLtTxhtxFteuJxFy4A2hr/YoXgMA
	 ys50XWRWQTxS4saH0HqFaFFvSP97ZrcEbKouexmcXjyEXJQb8C2l9yVutThjiMi+y3
	 U+FB6KgCi7L4Aj3nyaq488ZY73l5SxMMvE0NhPFv9RuP2yvUzHvHJms5jZW6wMQ/D6
	 tpefsQ2I5aXEw==
Date: Sat, 02 Jan 2027 10:42:22 +0000
To: sashiko-bot@kernel.org
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, Gabriel Rondon <grondon@gmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] pkcs7: Add KUnit tests for pkcs7_get_digest()
Message-ID: <20270102104149.333099-1-rc4d5a@protonmail.com>
In-Reply-To: <sashiko-outbox-295286@kernel.org>
References: <20270101162336.93537-1-rc4d5a@protonmail.com> <20270102092508.57830-1-grondon@gmail.com> <sashiko-outbox-295286@kernel.org>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 85a21a5007eb56b3fbf9a04e62789d0c9dc1b47d
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Sashiko's description matches pkcs7_get_digest() without my patch: it
would return the 107-byte authenticatedAttributes blob in sig->m for
ML-DSA, with no check for a separate digest.

Gabriel's patch is explicit that it goes on top of mine [1]. With both
applied, pkcs7_get_digest() returns sinfo->msgdigest instead of sig->m
for ML-DSA with authenticatedAttrs, which is the 32-byte content digest,
not the 107-byte blob.

With both patches applied, pkcs7_get_digest_mldsa_authattrs() takes the
sinfo->msgdigest path, not sig->m.

[1] https://lore.kernel.org/r/20270101162336.93537-1-rc4d5a@protonmail.com

Ryan

