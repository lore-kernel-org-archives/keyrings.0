Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521336;
	b=qH2+Bww8FOM6JcRU2iWz7NJxNVDZk2kfTJbnXNuveGSp6zptH7osxHWb3orbwKkOFWRR
	 JHm9K4pF1pkwqiSOS0BTl9MnVHvi/IIvLTEB9Z/j1IOTeXev9dmujA1ndABOs/GMoHzXI
	 mLhR01lj9ny5HCyBsL2+NAMQk2KUZr4RadWOuOhx5wWMA/cADd+ZPQ7137O4oqmT/tfWq
	 wYwGXAkbOF2N/ztPw80bQqc7rJRvYb+vLUG519MtUo/S2QQIhVJUtCkJSfo8QdCeH8lHL
	 yuI7Re1Z8aW6oyy7ubcuVp21LVQjMVBWdIRyWd9NJ13yLy8Qb9D/W23FIIWQnW13z5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521336;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5hcUHAqn8Ikh0o7LVyckb0UrENjFxTKGkXn6yFk4Hxg=;
	b=T04E7vu6I+wOJOjuDxO1SWoYXwWbNqm4XSRBdM2aYNiimQ3OA3sYOkP9hF1xedm/LJD1
	 wN5nhIWoBqc7m1nWp4q5a8mUBpyxqFqHRwjFsEDsbOdo2hiB+kb6D3BAwi/k5ztEv3Nxc
	 5NttVFQdfQOJmvLXHmARNX3RRIzTK0OKfzu9kAmu4scxWVh8e1n0gh/30LzoXFiNxkH7k
	 WXKKXf3OMlv5SdvaAJM1zm2aIb4+dqQAqGBinvhBUg0fpd3hhv6HWrMOGetCEGNwCTomG
	 aA2R8CuLsXWeo8HIMBeUm1N76jtzZvazRPfsHNteox1wsw2E4CX28AKl72jnGVpAm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=SdHPJfG2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nU4v08VT;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A05C606A31D
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A05C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=SdHPJfG2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nU4v08VT
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 224E813004A9
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 10:28:55 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:28:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797521329;
	 x=1797524929; bh=5hcUHAqn8Ikh0o7LVyckb0UrENjFxTKGkXn6yFk4Hxg=; b=
	SdHPJfG2mH5lGjXYADfFgUet/98yHfMmVx1HQHHc0goupDrBxT1PrGgSCalWMnpB
	kNRM1oV/Tj9a+RtyF3ELYVwei3ygHh430gAprsC/rBTCEgDTCn9hJTYxl2vW5QdX
	3FTQ7KL/1becb/Udw18qdXF+P4SeVTcTnoxrkLXF4b9w6JBf2H8TJNpBPF168VoZ
	Z6rmFTZRXnSBh9j6/nsg9K/Kr1GVQUeBAAsx41uY6ECe3l1Ws6V3Ebn5SouPwuAf
	sQ5KoegRnMaOUtBUkJAFM6h+mpD4SM4jefCYzrZqMio+D4j8Fnz4xljhGYwoTNSh
	0lUe6T1O+qai7aZXjcR0bA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521329; x=
	1797524929; bh=5hcUHAqn8Ikh0o7LVyckb0UrENjFxTKGkXn6yFk4Hxg=; b=n
	U4v08VT0Y0vuX2bTzNKykoQguh8qSxnuHNoRANGoDhPkKYxTxkCKKZgQys5lIAML
	S1EfQ9WGymZw43G+j6E2v9QC8Qf2+JbUZnY4aNZcLuTYebKwU3CK5U+e5qpBnAXs
	G5qb1/Y0v5IX3A4tZ/izI2H/yY+eZ7fCACrRRdQ4FhR+hZhSOicK1siVR5DxAuZD
	FG/NycYtqamWvAHRjeM7AfI/PUwE4p/Yuge6EuDWaOYtYQKXVToH1vMs9zNvy8T+
	xSdUfbF8LeJt/x/f/GExl/Cfx/Y/lI2JZu+1hxKxmRB7c1WScgI6zD24DbQ7MT2B
	8F2+wLfe7VTz+bgfQB14Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521329; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGtleXJpbmdzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:HtkpDdHZ2Itefr/RFH8czkBBFgjlu4KAxGuRD8mq8WIli2F
	3GGe+JXqkSoRGXYXMmNIvCI7Hor7ovgaWj5Uj3v75W8+VYTprxW6LfeLbktObLHI
	L8KKcbCc7DzCB7h78z5hF7W0g2WfkyxkDjR9WJrz1O9d6eRGEnLBba/uSdpTOAoL
	PRVkM2Wl3MHgVdaDgxnr+lfktaececcwWpWpauXZ/Y7d/Wurxqz+ZHU+vFfkkuT+
	2ruCfJJbFS2FVjrEFpXO+ZcifbEo52jJjlN7n4WwYqjSxeIn38sMyYSqW9mX8ouj
	8aRgHbh9cEW1Kr6us8dFnzRUoyRBxPmAnJBQreg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VquqD3iZXJcOWpnUVP1xJjbD+isBhsrhyTw48/0NiFs=:6NxL2IlapEFxjY7aMrTjuB1sBHe0QFvg4gUE0lSImZ0=;
X-ME-Sender: <xms:sP8ja8nYWxhcgMAf_B-RUkbQl4bBVeb9jsyhh0rx2mNslgTI4OPI8g>
    <xme:sP8ja2q3uuZhsNi6yjRiLktoIp0pUcklxwuAj6n8kXDFa9FOcicQJVMunlXgq5h2t
    qY2c1kRNgGEhl5y7oosjlfgmm9ZbFnD1FRjGJXsKT3ulvux5My84dpn>
X-ME-Proxy-Cause: dmFkZTEXtCKqN0MAyIfCnVe0GVbAD2R9MCXoEXp11h+vqLKsys/rSXr5Y26m5Zgca4xWEj
    FST4qxBiD9ylrQBXJsvro/5X0p4ZgMBac7xj6Hb/7VDMx0dtEtetIINV/CJCVw3uhSm4D6
    +1pHQryJmZOle7RN5PL/L5lItleW7zgRTpQmU9HeF8+/pSytzmuj1l9kTNV7r8eHx0i463
    snm9FxUAE8oEAu/V8T2xwdIGoU2650v9aT2V1oo5XT9QWWOqfJzfx707qib6QxnAScFTrD
    Q9DnnOiJsX0B834oXw2uXZyuallDGFWOIP3UnbIYIkff0IyQ0txoROE0D4T5RDPbmdcRU2
    FlI/QyrrwS50m1e3dO6GHI6Qs87XHYecuaD68HhfYghegWx4yekihuqAYbBE0QtOApxAIZ
    LudY7ozAVsgwJZ/rtq2tK43CpHUvU6zImEUiRibWUlpkTH/VT+4o2+0qaaAl8wObIGKwAs
    ATpIkr8QCkcJfydL1KWnX9QPb8cq+BqQwKxCMP8M3Pt7J+7JDsYChx6iqYZ6jOUL/ndPEu
    zxr6kKmv79+IXjOuZVtEVyrk7WWS+3KAsUcEzPeUPH81zDkeuiHIVwd+SsvkaX7Wy0DCX0
    PoFOUjgOuPZKuotTjYILTNtu4lgX9RcSXaQY0GkdWGXS8yB14+t9DhSzlKiA
X-ME-Proxy: <xmx:sP8ja_MU3ozBnTRZbxvzY7Gamr_bg8l7ZVpw2bL4zqYfxdPqXpqIdg>
    <xmx:sP8ja1GgzxJKbFqwViPwkEEcV4fQwd6WYzurc_hSe1IXyoyDUrXsmQ>
    <xmx:sP8ja9pM9en8qGPDA0khoDjcdHRM9bV7sEypobxG_Yxu3btJrJ51GA>
    <xmx:sP8jay-DB9xMvh5Qu4bvNEEMX0cqfiPnZE6-fvXg3_QZMrx9T0JrlQ>
    <xmx:sf8ja6NFPsQlS4HEnbReP67Mzy-5oWVdLrydF8cIhlm38W1ifX274mpn>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 17B3CB6006E; Thu, 17 Dec 2026 10:28:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Matthew Wilcox <willy@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>,
 Aleksa Sarai <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>,
 Kees Cook <kees@kernel.org>, Andy Lutomirski <luto@kernel.org>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?q?G=C3=BCnther?= Noack <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 00/15] fs: add seals to open files
Date: Thu, 17 Dec 2026 15:27:04 +0000
Message-ID: <1797466330.dfa579543106@bacik.io>
In-Reply-To: <ayMfV-aASdqJgqus@casper.infradead.org>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <ayMfV-aASdqJgqus@casper.infradead.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 11:31:35PM +0000, Matthew Wilcox wrote:
> so we go from 23 objects per 4KiB page to 22 objects.  That may be a
> price worth paying; I just want to make it explicit what the cost is.

It's 21 with and without this, because the filp cache has SLAB_HWCACHE_ALIGN.
From /sys/kernel/slab/filp, before and after:

    object_size=176 slab_size=192 objs_per_slab=21
    object_size=184 slab_size=192 objs_per_slab=21

What it does cost is that there are only 8 bytes left until it's 256.  I'll say
that in the cover letter of v3.

Thanks,

Josef
