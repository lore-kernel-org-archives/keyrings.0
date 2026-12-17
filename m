Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528973;
	b=wqhtGIorUgrCTaV+79gDzJdERyRl+gYY3cvxWggIv3CEnrhAf7LcHnwYIkGr9t02vP+N
	 yRH9gRB2pnlRMvteL5RNQtH6MSypfISO7h7ihZVd4wRVts+yXCa6In5BEhUJu6TIETfrX
	 wGeaK/HiBCe/o9pS8BRuFVh7mUJq0sLDjMywIFawfxxg/JZ+Lumh8Vz0sDdjqoviqJxTB
	 XpWWfvl9PGhslwxhyR1Ll+/BZlpkH3CXU0IHHcx6dpaa/L3uwnqprJvKQ5I4oO37+TOrX
	 AmWHQUKMb8hLLbYX4faeEpyEI8GrJljTubi9Y6HpT1+YNbM5v26eQYScRE/kjkpNa5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528973;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7xVQ95hlf2NHlPB6eAQw5DD4qjQD6HkHvT1HCpxru5s=;
	b=Dx73tvXxTSgNG/Ij9qIZh0NBO2gEtaN8cwOAfBf3jCAht8P4kiH9Pxa2zq4wi0qFAFgo
	 RnAAQfXlGvHP2YUpS3MiskjcPklBjxghK98YGxlOTE+zCVd99sLOGC41jgbG8EPkoW1XW
	 K/1EBpApYeu7wNs5xhutJCDcS2lXf8C1gwN4IYeoCPBcDGZ0txAV7k8sgL2pqCZsIU8V6
	 BkwQl0xGKNuWIL//HiaeSnxXMffRo+lehDZOnNkqXtDtzQTGqLCPS4W77c19Zyn5AuO8Y
	 kKk12wr99X8eUl+TNSK7BXlGBr9b+qOXmKPR9lI+06qcTugFoJqUfn76fhqs1n0yWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=P9Vjq1f6;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF609606A331
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 17:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF609606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=P9Vjq1f6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1797528972;
	bh=gkBWrDPBzACFKS1/FlKYeeWMNHeSZPwfkpyCdM/9vYM=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=P9Vjq1f69kK4lKf0mnFUa5DAP09o+duoy5JNNHds5q08U0DRSdeO51CvHbPLfnyzL
	 V1LowUBeFKGFpk4RB/M5pYDxaV1Cqqp5vnH5q5AK9yAZQG8+e89DxwpeQGLVe+sKkt
	 eG4rGY8lwxdBWKII4eZVE+UNe8WyWjUneZX8pI3Y=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id DF5D91C03C8;
	Thu, 17 Dec 2026 12:36:11 -0500 (EST)
Message-ID: <5932d49d7bfb99fa6c4f85af6044fd5a3e8a9ed6.camel@HansenPartnership.com>
Subject: Re: [PATCH] selftests: tpm2: fix wrong output directory
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: sashiko-reviews@lists.linux.dev, keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Date: Thu, 17 Dec 2026 12:36:11 -0500
In-Reply-To: <sashiko-outbox-275769@kernel.org>
References: 
	<19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>
	 <sashiko-outbox-275769@kernel.org>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 17:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] selftests: tpm2: SpaceTest/AsyncTest setUp() fail when
> OUTPUT =C2=A0 unset or empty

It can't be unset or empty in kbuild.  I don't think we support running
selftests tests outside of the kbuild environment without setting the
necessary environment variables.

Regards,

James
