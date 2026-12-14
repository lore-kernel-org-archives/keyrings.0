Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215329;
	b=G9T9UfOuRsY+3FnHedQZfla6YFMP9nW9tO9mqaTaVOqhqI42jcUrt4IEOGWpG3beLi8F
	 62YbGbpMdJ58GYi/kbfSATGowspCYfrTEVYZtCmzB1W/oBUg1k4MqcyTJJFV75YURSoxq
	 /Ly2DzTvvkkLGXc1TpGtLxC4jo5i/jllcqfKElkx9KX9KcHkfI7rvOprjgPAIOEHRC+HJ
	 tRXyxKryw896/unkTxOhmHcdCiY5etNzU38qCAWadvGiv43fylXtIXaeNY4e3934Jihkj
	 /JyK5PPy7j4NFrCF9FsDhUZ3ZNNnH8NFrsWI4hzsFRuKeXozG8XmCpuOYXxbtqqWobg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7wYmGQVmPKa/hO8isyh8r+6fQ6+YGDt5zcVJqnOSG9c=;
	b=CnFDiN4nYAqRfXHouxUNXeIMuZ7+xdYud5Z1fo4BKNGyopwXwrlauDGisIh8OP//FLHk
	 iZ2yjU5uunnRLTFc3VuBwmF94TgOpQHNUihQCIL5xghsGSRA0m1S/qQrbSNggl+CST4L/
	 TZM1OAg422Kpmve792DrwTx1B7h59vwtVYmTw9ebEAjmBO8gB5wQXtRajt/9i9U2qNvun
	 zlPTZAp3qkNGSew7kel8VgTjiw40VfwjojJed3/2FZKZkFBiIQlTNu5OROjC5nZYZnMzP
	 eFdZ36nQX/NyB7uAFAhoqyPuDcWYXSi4jhMj00YoatgNczr+I0MVdTaXqfLa7sJx4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b6V/Wqrt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A6B606A31D;
	Mon, 14 Dec 2026 02:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6V/Wqrt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAAEA1F01565;
	Mon, 14 Dec 2026 02:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215329;
	bh=7wYmGQVmPKa/hO8isyh8r+6fQ6+YGDt5zcVJqnOSG9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6V/WqrtoiQ5HS+ohGy0VSlDRFLFVPgPcvEq6/O/rYXKqdbpL3GJWLrqpy181r8Ql
	 BXuPRj4PRl9psaEBbWmmsXueISpzV5gWA5Qx7e9h5hndW8qduoLA4PXfFfQChZVoAN
	 E56CbrJMsAGkobRPUuJVROg9YK7+f3FzgCP4ABdxbUujeygrPtfRRuLWEBwTWt/KCG
	 k0yuIgzWaJIvTPbuRHzNspHlIK61AhqgSqTIH9e2Sk0vhLHlHRLjSDynjYlP0FsfL/
	 xscjcFrIls7adu5a7q8Fsnv+4osxdDgN7gJM44oYGou0S7HQkKRQzANz/jAn8iFIZl
	 ajzVyoun6c6sA==
Message-ID: <sashiko-outbox-267642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/32] tpm: Validate the primary before returning its
 handle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-security-module@vger.kernel.org, "Alec Brown" <alec.r.brown@oracle.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Daniel P. Smith" <dpsmith@apertussolutions.com>, "David
 Howells" <dhowells@redhat.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Jonathan McDowell" <noodles@meta.com>, "Justin
 Stitt" <justinstitt@google.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Peter Huewe" <peterhuewe@gmx.de>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Ross
 Philipson" <ross.philipson@gmail.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>
In-Reply-To: <20261214021420.1799762-17-jarkko@kernel.org>
References: <20261214021420.1799762-1-jarkko@kernel.org>
 <20261214021420.1799762-17-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:28:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: missing Fixes trailer for tpm2_parse_create_primary() bug
  fixes
--

commit fe0ab1ff157bb320dac963036acd568061e05465
Author: Jarkko Sakkinen <jarkko@kernel.org>

> tpm: Validate the primary before returning its handle
>
> tpm2_parse_create_primary() publishes the handle and point coordinates
> before it has checked the complete reply. A later error can leave the
> transient primary loaded.
>
> Check the parameter and coordinate lengths, compute the name from the
> public area and compare it with the returned name. Publish the result
> only on success and flush the handle on failure.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
This fixes a handle leak, early publication of the handle and EC
coordinates, and missing length checks in tpm2_parse_create_primary().
Should this include:

  Fixes: d2add27cf2b8 ("tpm: Add NULL primary creation")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214021420.1799=
762-1-jarkko@kernel.org?part=3D16
