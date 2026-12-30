Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659877;
	b=kxua3zWhXf1oSSzXG9F+2hHPrDK6EE09UuJKQ/shjcZ1bmVwmROEl8IHuVrt2kx14y4i
	 xBEDXag5/7TRswBkJXNWy+Lpi4HtLgbn9I6xt3/X3czIzQpMsDWrwiMpWcMYhpCDyqsEh
	 FLAeDM6x4uUQFOuGMpsunU1S60HMmQmpQ64C88yJMct0n6iiTA6ChaCqP8M7Y/Yrctw9L
	 LW7KlXv8YQB5FhiAdqQHtACxiajl3Yb06Tjpsurft2CvCXkkCQO/jGlxOmGo6VP1giOky
	 JpUM/Km+IaJVVJYe+GMGOzUJYPOzTefPchpSP0P5oOsZ3yXxH9txoBbKhDNvu7KnZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w+oWO0e2hQL7FZwWNxHFpPtatqWV2t+1WuCHPldSIXw=;
	b=3j5P8dKx+f8iTqdK/orRGZRuayDiE7qNq35vw/J66AsZnCkRWWJrPo9xkjcb2VGGNsqE
	 ywgvMaOFwW5Sx7txGrfTJfCSXUh6xD1rLhsy4uKinvJqceal217h/mO02QDnu/At+LFBd
	 hEHcVUK0j7u0YKqyRq5NsmFcApX/Ox+MNkap6cFPf8zG08JoQlbtnlpkQn8RNPDyePWP9
	 McZypUTMaKnCczMFnnP9FXEgJQbWbxy/lLiNBZybrV+p9RiKycaSfLjIDrtFBPvduE+2v
	 CepkZtLPiiu+GL99MeYByoC6C17QhCuDaZSA9d4H0QqNRTgNfWOXlv817/TRSyaXojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASatFOi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 09C3D606A691;
	Wed, 30 Dec 2026 19:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASatFOi5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 57C091F000DC;
	Wed, 30 Dec 2026 19:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659876;
	bh=w+oWO0e2hQL7FZwWNxHFpPtatqWV2t+1WuCHPldSIXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ASatFOi59zrnCsrZrwQWBWqBnzy7q6ZWhdGwb9IfM5Xvwq8uNjNb5HhwrPcQAGhpU
	 6FMgY2lgFuXzJiAOtKcpbJuwFlwtZXQ92t0OjnFo2xi7DfG0azapOmM3F3lQy1ps+J
	 KMeREfEwP6yu9kVvsaTAWl2u+f3XuaaiEHIGw5Oe/nadPrLKI6jW637/6zknrlczdh
	 MdSaKlZqdjWEoFhSrrZ5oFv5L51wR2gtroT5Vr+hreBxnBlVvvIEmyou1kgFFP6013
	 Szxgg9dz6OGOEOWvc2eVK1fKYpp9yvhlwd4jY1fQiNOKwxTc42RITAvwoHY3Outxw5
	 hygm1zcN+p27g==
Date: Wed, 30 Dec 2026 21:44:32 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: dhowells@redhat.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] KEYS: limit the work done by nested keyring
 searches
Message-ID: <azVfIO__RvatexPj@kernel.org>
References: <20261230131743.1916-1-ihopenre@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>

On Wed, Dec 30, 2026 at 08:17:41PM +0700, Lee Seong Hyeon wrote:
> A search through nested keyrings has no limit on the total work, so an
> unprivileged user can keep a CPU busy in the kernel for tens of seconds
> with a single system call. Patch 1 adds a limit to the search. Patch 2
> applies it to /proc/keys, which searches once per key with
> key_serial_lock held.
> 
> Tested in a VM on top of ec4bfec84a86, also with PROVE_LOCKING and
> PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
> keyrings, searching for a missing key, refusing a cycle and listing nested
> keys in /proc/keys work as before.
> 
> An AI assistant was used to find the problem and to write the patches, the
> descriptions and the tests. A reproducer is available to the maintainers
> on request.

It is available for anyone on LLM prompt request.

Br, Jarkko
