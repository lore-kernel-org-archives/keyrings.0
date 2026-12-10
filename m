Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869454;
	b=FE0ZMkyH2gGJ0cpiAy6rkAkAanyIUwvsHkXEOUvB5fxVKMcI5vPofFX22S2367rVHxLJ
	 HG/kAHXSrlffZbTG/63ypRU1smmHv1SetiK77kQT0FqXD7eR4pNQg/sT+KiA7SKtZwrUR
	 c+SgZT4dBrccvGpuTFjJjVmZRzUiSNpEqrzPWPgUOE2Wez4ePw3MlCFZ5SrcbZ5qOlu70
	 FJ3pr7BnHOq1IgFUjLPgBLR2LRkMiZcV4/FjhUe+jAAsA30NT5YePEy7oFEACy70aa7fw
	 oBpu11nWUAWVQ7u3hrPmqUEY+bq3qXnjZ5SiDDZvN71alx4A2tx3OCFlI434Dur4/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869454;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Q3XlNPnMK0SbXJd2xx+8/eS4i83UnY8p2XTCydfzx28=;
	b=ltWz3yeTeOXT4HF9389+7EW0qSiyGBjr7vWrLS3oShcLeWw14B+1rajm7VLy7VpipAHH
	 dnggG2YH0dnGZw7Osap+gfM2kfFhUsh5+0BULeeidhvTEAZugfHyilU3y9hiMJcywbcba
	 IAXGueqjBWuC9IZUd+hC9FTRAvMFWHp3D6eGaZ2OYXXM7tAHmJRLsp1AyI/ADKRLx+b1z
	 WpCagADNM2gBaPyQQC9SRDeyxgZYjhIsda2nC6/SbjOcewc3bJfM/b2uaInGi9TlfIgtk
	 D6RddKAzPCJsVM6COG04Xc0Rla2YWcVRHFXtz9yM56X+6YG+UDGgDAn1oF0eWbWecDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuTxs4R4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AD61A606A32D;
	Thu, 10 Dec 2026 02:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuTxs4R4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 09F741F0092B;
	Thu, 10 Dec 2026 02:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869454;
	bh=Q3XlNPnMK0SbXJd2xx+8/eS4i83UnY8p2XTCydfzx28=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TuTxs4R4xhVHhMvoNH4APjHiU893DNAxzmVcnvhFQbtdZLEjWg6rwXMTwX2pTpyg/
	 Bm2ydc+oC3TW8vi06Gv/4Df+zBom5ruAEcbrQdF5Jz7DKI13G5geUzo5Aao66IJhRh
	 DmHfU8VVSzf04Hi9EPiAhaZps/OCNICZ2yphi9+R0DXxKiMmfVD1OeOW2YIXzid2Qq
	 3/btAMu4sWo/pDqVqLPZdZXLfeK3SbnmFeER8QERZsISTp+J6hRdvbckFNuQlH/glu
	 +zRpjz+LSGhVFZLoUjBRBHgXxJzwARetI4RFKJ+wkFtaV44z92UW/5IZlApQn7eh9G
	 dy+RNv5npK32A==
Date: Thu, 10 Dec 2026 04:24:10 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: David Howells <dhowells@redhat.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [opensource] Re: [PATCH 2/2] KEYS: Check for keyring cycles
 through restrictions
Message-ID: <axoNSg1-gY8VWnRZ@kernel.org>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
 <bb2b38c4-08a1-4d4c-b1d5-ae14127caf09@mid.andrii.net>
 <axnd-7O8sPSLR3VG@kernel.org>
 <CAFyqtiseczh9=9ooRnpw-X19Xv49-YiAak-5Fb1ypcyBV-5Mzw@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFyqtiseczh9=9ooRnpw-X19Xv49-YiAak-5Fb1ypcyBV-5Mzw@mail.gmail.com>

On Wed, Dec 09, 2026 at 03:42:24PM -0800, Andrii Tereshchenko wrote:
> On Wed, Dec 9, 2026 at 3:02 PM 'Jarkko Sakkinen' via Andrii Co. Open Source
> <opensource@andrii.online> wrote:
> > Please at least write your own commit messages.
> >
> > Applies to all three patches that you sent. You make zero effort
> > rationalizing your code changes, and this is a problem regardless
> > there is a bug or not.
> >
> > Br, Jarkko
> 
> Feedback taken; commit messages will be redone.

So don't "do the commit messages": it should be a side-effect of
understanding really. It's for your own congnitive good really, and
really just "do better and you feel better" is IMHO a pursuable goal in
life in general.

If after that you have wrong understanding, it's written down and is
heck a lot more useful than this weird LLM transcript. Then there is a
something to discuss and address.

Rush neither wins time right now anyway as nothing will get anywhere
before next year anyhow.

Br, Jarkko
