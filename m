Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530010;
	b=Mv3Emjr+vzvr2TS0vdXoApSD66wLN6zZuemTpKspKZr57buVeGzC1cNnkcRlZkzNIfwm
	 8v0HWHxftqs7zO775KuVZi8tbdPpmq9ovV4/nXFBSwwSFDTErtSQlPDlGGupyf7jMwFMr
	 YnxnoN24HOPwcSmv+4EZQrMG5/mA704Txl4OucdoWwJ9No9C7NIzxsQMmacdkQ7ZgEUST
	 +Jra35Un0TRcb8DKcfxiaTmiUNfPOPWjgarqMfkwmaEAR0ByU1XHzYmCrLvFKayvjKyK5
	 fnyYnLrBTxiMzGg201UMufnqfAzCX6z+z0creNTFNQ3XP4SGZusZDETVz9pvdbfF/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530010;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XFzh23r4f1lquw5a524jPcD/XtN1+bkHEWJ7yhSEkVA=;
	b=udOPyi+euiAgiBO9jJhAO4jpQxjbmYw8sSgvg6LYSErJf7mN2xAWkaVYnyMUO3GzhybM
	 Ig2rqtmNxTzdWN9Tkqv1CQ96I1aRBSuuQhX1jvLCXFZX9WncW/sXTGcKGUe5Nf8UbHmu4
	 qVyre5VajlDAPOnBtaQ55MdmWogGFj7eOnSh8jjnGc0lOukPMh2JzBFd0Z8EuW3fPmx/O
	 BqeaJ0qwvpb6puRw20CmvIqIt1cnZ4RjzzTVVY76HEaW7qa50trHTHZsD34Ditkf4lNQI
	 elAbcUdiVVfC3LNzN+6PSR8x5G7sYUbKc/+pN0E42JP4elRMcYohq4ExV566zqdyPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpgZb3+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7380F606A32E;
	Thu, 17 Dec 2026 17:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpgZb3+E
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 99F1F1F008B5;
	Thu, 17 Dec 2026 17:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530010;
	bh=XFzh23r4f1lquw5a524jPcD/XtN1+bkHEWJ7yhSEkVA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OpgZb3+ET6n/fjCf4Cos74UIAy6aZMKtZpOzmeEyzJvuedFwTmkWA8UECLMgpC+Wi
	 MI0aEEAeHEYin3Uw8O30IX25iMF+Qs5HPiIjkninV5SFogMjV1is+LtzVaJz2qNL5k
	 07DgdrRXqkAuoUB8tAFgT70qQGQCM/f0daHBw+97tpRtwvDJElAWe/IvgQ6xqErqQr
	 SqD5gRW7LqORALLT822d50AdGO/CXJu+X4benMy3cFdeiczv8MfUhxaBWK15CyoYQm
	 KRGIzmZ0EUDhYeiHPi/xggUGlWXpBPN5n2zZ1YJj05nFTjk2yr5AzX/bzOFsIdpfly
	 qfCKTnZrhZ0TA==
Date: Thu, 17 Dec 2026 19:53:26 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: keyrings@vger.kernel.org, linux-integrity@vger.kernel.org
Subject: Re: [PATCH] selftests: tpm2: fix wrong output directory
Message-ID: <ayQhltQks03kbLQD@kernel.org>
References: <19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>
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
In-Reply-To: <19188b11e2eb233e1c82ffc257677492403c1ff1.camel@HansenPartnership.com>

On Thu, Dec 17, 2026 at 12:21:33PM -0500, James Bottomley wrote:
> The current tests don't respect the make O=<dir> parameter for their
> output logs.  This causes a failure if you're trying to run them from a
> read only source directory with a writeable build directory because the
> tests fail with a python error trying to open the log file for writing.
> Fix this by putting the logs in the correct output directory.
> 
> Fixes: 721cb3c8bc88 ("selftests: tpm2: install python files")
> Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>

Thanks!

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>


Br, Jarkko
