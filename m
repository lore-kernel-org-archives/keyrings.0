Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821186;
	b=OTUjmvgAYz94sWbTxSE4PZRYXRu/OOAcmru7GiyG2hOR3CaCNn8cZhJRzLkElJjF136E
	 2VafYZjuyc4hwtHFdtvq0UbnHnZppH6pwi7bz3WDRfgazhaQecn5LLmVuTQW0+BFwZJz3
	 b772VywmKg9Rnppuogc0d35p26Ye/qkh2E52VC3MLCByAmLBX0fynCG6PIMC4CTOoti+W
	 nmqjvp/m49uuHr2yA2xrXTrcId7e7rAyVA9LfNrpmwB37Ev3J4TuDM8YxaJns5H7x8iXS
	 SjmuTt4WSnzze450fohBSBALGXVapNa5CssDCr7fCqWNvU4TBqpoJOiE+R1j9Nd8DdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821186;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4fQWMSX5tDta3IKz3P5QH57OMRBvsmi1fUh7Po+3m+g=;
	b=Wb4bzbCXmLA0YIYVlUB7Zj0aWkLMn6dlkTBGnYG7Hk6I9mIydkNUnVyee905bHmSgAoF
	 nvQi5NQyodaXtIw4iKXXcoFJ0bZxIHo+b3yXDjKkA0lC6CW2K5j/2IUQPFKyiyUmByV5k
	 08hFmQ0Uo/uvbu6pZgv7Bzxre3wigJSoL3UpOW+6JOq6zRaMnxfnrresPaFArEBXtW7H7
	 5nBfGWdwdA4mc6SKwGmIiEmpRs62d/PEaIuTCaF7mIRIwWJWM2tUlWpp7qh3LghRI2EFa
	 16MHBu4ooFugD+B5c9LrE1wObXNe+Qyln6vzwwZ+jjJaKTUqtHDC83EWL76tekjBRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=MiL2+HBU;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C34606A683
	for <keyrings@vger.kernel.org>; Fri,  1 Jan 2027 16:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C34606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=MiL2+HBU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798821183; x=1799080383;
	bh=4fQWMSX5tDta3IKz3P5QH57OMRBvsmi1fUh7Po+3m+g=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MiL2+HBU+GBqmXl2LHU1x3Ay+AtYqo33/pdzuIwApnhJH5bSAt2/7iPGALBlF6WFN
	 ikR5IOiOk2XnB1U7DuugzphihD9ac7ANPDOVG4RT3QQD+P6sfdc62AWJL8hC4KAsLU
	 pAF7FZn6CIRUxgVv8JAhqm+VAb5P+rN4EEImCCc+dYmsH4LlUthJKvZtUvX2qt0NLt
	 afMFI0us9WolwAqggrtjyrJ+rQjQctJpRWf8i2ateVykVgDGEotcI3kHMNvNeqOzvq
	 pAnCvqS1daSfnU9t/JP5NMcTnps1inOtl6ThmowPmchN8JoEzkTuXkw/zcf3YyRv4g
	 RxufiKf96ccZw==
Date: Fri, 01 Jan 2027 16:32:59 +0000
To: Gabriel Rondon <grondon@gmail.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ignat Korchagin <ignat@linux.win>, David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
Message-ID: <20270101163244.95109-1-rc4d5a@protonmail.com>
In-Reply-To: <20261230132156.14823-1-grondon@gmail.com>
References: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com> <20261230132156.14823-1-grondon@gmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: f96db1e67c771b98982be00bc91abe45adc55455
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

Thanks for testing this, Gabriel. I've sent v5 with your Tested-by on
1/2; I independently re-ran my own verification against the current
tree as well, separately from yours, and got the same result.

v5 1/2's Message-ID is 20270101162336.93537-1-rc4d5a@protonmail.com.
Please post your KUnit test as a follow-up on top of that. Thanks again
for helping to test it.

Ryan

