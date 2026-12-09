Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858205;
	b=havHuDh6L1IwOCHGXlhTK5k3n/YVoKtjskrg26jWjVQQeU9+t2wE69n43awGMS6YFzQj
	 DrFN/NI4m2RZvfnB/onAh4BuHEKUUPIcUqvcwIw9OaLZEV4+4su+1W1fPCFL0iYFrmote
	 NX5YStzky/bt8erzZbIlxgtfAdhVZJxucQDJTygYvvPIICGGZYFU0HyUzFUwUE8gRK53Q
	 1CFYO6VdWdOv081pdXmy66gqc9nUfmaWqklzLxgAlLQUqO8jaPByKDqMCjA4sURjxdP5V
	 YSPIYBPx5O1y7ZI72m7kLLMBH8ImWwhwuaVYOD4QiPb/zREIYtMaiZLl/sRffUU4LJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858205;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5+J3bXIMkztyi0fhvoxNhMT/5zcynNqm4MRTyKA65/g=;
	b=Lcd6jfFS+F6PZyd0v+HZEbGhu7843o8PqIlBLuCH7qM4wYNRADHS6fsZ0/iKUoyvyZB6
	 8GI9hhSucXDH+I1+aDsoOvyMeELxcYa3rBn1gCr3sk9HHdtE4VD99LdjhURKeH27aLvAN
	 0bTfvfK0bRF5aHz90AZxMSel48wkIjxPBzKcbAfZkQPVX8Z8bSZZi9r2DmbmZ3DreHfhD
	 SyLDHNGrIunSBYXHW0VYO2rnNxIIaK30bL0LyFAkzC8BoBRzTeqVJ4UQvoHZdiMTRfetE
	 7zbDRtQgkL3NipHTh/yt/Yt4P6xRGBa0NRB7EBpMPMu/nvnuv7nUr7R5g3TASinA4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTcji2wJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6898F606A31A;
	Wed,  9 Dec 2026 23:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTcji2wJ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C15441F00936;
	Wed,  9 Dec 2026 23:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858205;
	bh=5+J3bXIMkztyi0fhvoxNhMT/5zcynNqm4MRTyKA65/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PTcji2wJ1bTIPcWzgU4Qn2zuzZW8bSApvqRIflE8SjXpHYjFmoJJEG3CnS4T+IzIy
	 /ehogHcjWmrBZUy6lf4a9dEBfZZ+XlU5qVoMbEoHoEuIaC7JCrfl6absg5CrshIIEb
	 nwWk22aQ+UpODKvfK9jBZsY3zS5nUk3lHoewCF8xmbtIOz+DvVggDepi9tBk8sJSxN
	 XiZ3CfO8vpTG0EcX+FPrgx5jaoVFNsle51KP3CtC7PPL+MKz/Pi/tg18c4kfVTccZA
	 QmJ9aBYxYekNBkpSVQNAkiXQ1rOgkZ4O9CDgqDiR7AsCLcOdHT6qts118QZuNA9zXc
	 Zmnf3MWVyOxDQ==
Date: Thu, 10 Dec 2026 01:16:41 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] KEYS: Check for keyring cycles through restrictions
Message-ID: <axnhWS8DcrWbsNqO@kernel.org>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
 <bb2b38c4-08a1-4d4c-b1d5-ae14127caf09@mid.andrii.net>
 <axnd-7O8sPSLR3VG@kernel.org>
 <axnejYEZ2ZMsvLvf@kernel.org>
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
In-Reply-To: <axnejYEZ2ZMsvLvf@kernel.org>

On Thu, Dec 10, 2026 at 01:04:48AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 10, 2026 at 01:02:23AM +0200, Jarkko Sakkinen wrote:
> > On Wed, Dec 09, 2026 at 02:46:53PM -0800, Andrii Tereshchenko wrote:
> > > A restriction that names a keyring holds a reference on it, just as a
> > > link does. keyring_detect_cycle() follows links only and
> > > keyring_detect_restriction_cycle() follows restrictions only, so a
> > > cycle made of one of each passes both: restrict keyring A by keyring B
> > > and link A into B, in either order. Once nothing else refers to them, A
> > > and B hold each other and are never freed, and their owner stays
> > > charged for them.
> > > 
> > > Make the cycle detector walk the keyring that a restriction names as
> > > one more child of the restricted keyring, within the same depth limit,
> > > and use it for the restriction check too: a keyring must not be
> > > reachable, through links or restrictions, from the keyring that its
> > > restriction would hold. keyring_restrict() now takes
> > > keyring_serialise_link_lock, so that a link and a restriction cannot
> > > pass each other's check.
> > > 
> > > Restricting a keyring by one that already links it, such as the session
> > > keyring it sits in, now fails with -EDEADLK, and a chain of links and
> > > restrictions deeper than the search depth with -ELOOP.
> > > 
> > > Fixes: 6563c91fd645 ("KEYS: Add KEYCTL_RESTRICT_KEYRING")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
> > 
> > Please at least write your own commit messages.
> > 
> > Applies to all three patches that you sent. You make zero effort
> > rationalizing your code changes, and this is a problem regardless
> > there is a bug or not.
> > 
> > Br, Jarkko
> 
> Thus, NACK for all three. Please, address this properly and make
> sure that YOU understand what you are submitting regardless
> of whether or not are correct as code changes.

And remove reports of tools you used, including AI tools. That
information has no value. Unchecked code, even in good faith, is
malicious acting in my books.

Instead of "BTW, I did not read the code" you should read the
code until your explain the gist to a polar bear.

Br, Jarkko
