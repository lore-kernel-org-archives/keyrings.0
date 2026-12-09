Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857343;
	b=P4FUDyg82NxRwnBuDS9apT4Cu93HmSuJ9ow+qpQWmlv2WiKXkMlR8HbbKl2AZwSusTy6
	 QsoEYNTgTnC+/xA3P4Js9jpHk2ZlU5izD5EeLQSvCHaIBE3HOrcbJ+dj7KyjOSDg2khOd
	 9LlFsKps4ZhQszbEk/ZwFFFDHsvCmJ+9XHp6GkrGYPvPJO1yUyf4FD1FrG6VZnL3f8RHK
	 0Y21y0v6RJN5KCSnUt3bHwv6COG3FdVs9M4dsWN+dH3gHFBbyiR63UklUS5/rfxgnMCbt
	 EEJKfagTV1AAYVzGHVXE3cQNQBz2AYEIzqix78HTIfJ5AIu2HvElUqglhDGtZeQO2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857343;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pB7vAoUt5LgS8RSnD4wJd7wYi8aZBfQE8/Sw9l8BA6E=;
	b=XWXwsPEqlutDwC1Usn8RtglcpcEYqSSESjUKIy7Mozl6ifdW+IySRnQs6OAmE35U2fRd
	 Zfc+SY2DUpSclhoJxseowKBMplBL2Q+EHRCwtA90+jVCa3BVSBjAT6UtyR8z96+wIxFKx
	 rgggBvUOzDMZXlZF3QwrWx0AonVcz1H6ZwZPDXr6ghUgT/zRHdowBpnvQB8RD2WgRF6Tk
	 ql/3U0tTZoRtnB6f2blBFK+EMR5WRV9RVIiDZBDiu2LCRJmS7sSnDND8UsfG8Gi+PAL5u
	 iS1TQyrpK/+d0235xgGDKV+IoqA+Bg2RvBp7sOovtcJql4NDaiu67Brbwh0fNYu6zIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LET5+/Tg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 17707606A31A;
	Wed,  9 Dec 2026 23:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LET5+/Tg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 36B5D1F0092B;
	Wed,  9 Dec 2026 23:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857342;
	bh=pB7vAoUt5LgS8RSnD4wJd7wYi8aZBfQE8/Sw9l8BA6E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LET5+/Tg0WBtFHaBqHtskLCgbfiu+Whe+trKGvsLr8/dwJ7bYkmoWI9D2FjPTGzjV
	 lAyRHAUbHlZz/39Xwa/jYCw5So+nnkMavEQkTnwrjTXC8JlR5rgELSV0TRBZwOpbFX
	 LSs1e29rK30048/RZH59+uZMssULONA7URIugVTGq9/QwUvky5IzPQxtUUIWB1QzXI
	 Rr7iQMIxI/4Z/M5FPBgi7FrIv+liwn1zxG2kt8OdqKPXc2D95hfGwTbWQQNbNUHfHY
	 mYInhJSqvEizzRnThOi6ictZIltNvQ4x4BnvzS5oG6mtUFzW+OesHsGOCLnYHLP03M
	 V9b+YhDeS3U6Q==
Date: Thu, 10 Dec 2026 01:02:19 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] KEYS: Check for keyring cycles through restrictions
Message-ID: <axnd-7O8sPSLR3VG@kernel.org>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
 <bb2b38c4-08a1-4d4c-b1d5-ae14127caf09@mid.andrii.net>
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
In-Reply-To: <bb2b38c4-08a1-4d4c-b1d5-ae14127caf09@mid.andrii.net>

On Wed, Dec 09, 2026 at 02:46:53PM -0800, Andrii Tereshchenko wrote:
> A restriction that names a keyring holds a reference on it, just as a
> link does. keyring_detect_cycle() follows links only and
> keyring_detect_restriction_cycle() follows restrictions only, so a
> cycle made of one of each passes both: restrict keyring A by keyring B
> and link A into B, in either order. Once nothing else refers to them, A
> and B hold each other and are never freed, and their owner stays
> charged for them.
> 
> Make the cycle detector walk the keyring that a restriction names as
> one more child of the restricted keyring, within the same depth limit,
> and use it for the restriction check too: a keyring must not be
> reachable, through links or restrictions, from the keyring that its
> restriction would hold. keyring_restrict() now takes
> keyring_serialise_link_lock, so that a link and a restriction cannot
> pass each other's check.
> 
> Restricting a keyring by one that already links it, such as the session
> keyring it sits in, now fails with -EDEADLK, and a chain of links and
> restrictions deeper than the search depth with -ELOOP.
> 
> Fixes: 6563c91fd645 ("KEYS: Add KEYCTL_RESTRICT_KEYRING")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>

Please at least write your own commit messages.

Applies to all three patches that you sent. You make zero effort
rationalizing your code changes, and this is a problem regardless
there is a bug or not.

Br, Jarkko
