Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525741;
	b=sE7Bhb/4n9AiZu+mMNgKPEizycYbubx02h7b3QfN6Ep5W3N81vBMljpfDNG6ZCRnw8RA
	 QtS491tEfSnEo6BV06paOvUfEM7CT3jdmZJLqjIDLgCxFpJWghThidRDRakrBBBsKlFsz
	 ZSzZt1lk8LBYNnjLQ0tjWZRcu/NVcO/WwEhHZV8emDhV8Tm6QAW5JqUAMx6J/kBctQqb2
	 3n+TT9Q1hNiiFf32k2y+gqQwGePSogPLxOUSGfP13M7rK+HFIRQ9sj/P6aRsxFBDzQEN0
	 9mXdB9UKQL+E9gYX7RT41hNFWRJbcELlkBFVkJL/jXNX7Dfzd+Wx6BK8TguACw8ORTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525741;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9Swi5xHwMR/tx4kwdE+YdXAfraVbiTih5RqZivYlrJk=;
	b=S1cZOAndT5tc6oZLGlHB3vSx01kqmzXHounFuHsdGW/o7C9doC7qeMv8UNXbDd5zq5ud
	 Jjlz+GxRSnZb3Hj1mwQC6vLxmSqWAyDpIYphrRS73hvuGvNGi9Pc/axneGsJaKuQ+FVXV
	 Trjq6iWmW1BYBrtiyshClPCykaPELEBjpSDcNq2hDxsVFDfriTmLVzSGWINbYXGioUNag
	 XG/NXk5qMjH6DLj/86dyMTd/ONUyyluGlXmjRJGEwCLrzJzY1gfpGwGe2daOCpsfBhB05
	 5H8IpEf6tNVSdCYshXRj/p5Ag+uHDZQb8kEzXIlIM7TGSiuTuUIHZkrK13W1b40kaww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verbum.org;
	spf=pass smtp.mailfrom=verbum.org;
	dkim=pass header.d=verbum.org header.i=@verbum.org header.a=rsa-sha256 header.s=fm1 header.b=aRyePEcF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WKEDLRJO;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EDA606A329
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 16:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EDA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verbum.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verbum.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verbum.org header.i=@verbum.org header.a=rsa-sha256 header.s=fm1 header.b=aRyePEcF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WKEDLRJO
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id ACE531380A65
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 11:42:19 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 11:42:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verbum.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797525737;
	 x=1797532937; bh=9Swi5xHwMR/tx4kwdE+YdXAfraVbiTih5RqZivYlrJk=; b=
	aRyePEcFXvGzlAzG4/gMUr34Q94mdGtvx5qslAVgIkgpjaNN8p6gaul5QHkBosZj
	YWNiGXl5uRvHuBc9eLOHgYViGsmmhi2IIPnVOTSEiXzsRJjGFbjvqcW+nP7yaymd
	jtFOPx5jn0uxdPhE5moQcGiP0gxfrDKSsKJWLrqEVIBzyAyA+/vyJelYYPc8yL7F
	cibAQnDNTABpHp8xPyXs06bZxLIHnR89V3gy7qfjkmGqwoSwMQb4NDFOKAX6aQDQ
	ygAwT17qJkNlMqb7Ddve52nyK1cj/X78dX6OhX36GMQTL4NlHsLzWJhHdTCINVVY
	MTmkk2FRiw2Q4RiXQ4PYyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797525737; x=
	1797532937; bh=9Swi5xHwMR/tx4kwdE+YdXAfraVbiTih5RqZivYlrJk=; b=W
	KEDLRJO8hdqNQxf4neb55UJqmObbcpMhxOmz4jlI/hjeCzQAEcVmIei5I+kshE2U
	2zi/Eu9APKmZr6hjuyEXVxAHanp6qVU74zZZiBo8LEQ7r5w/4cCjR83MAEeo1HHj
	/AGvTrOXzGFgGZOJ6qf8PEr3RQ14izET5ftyVxRRihJBmZejFoPzMNKVVnOTrQRq
	BYXM4RoJCseGTh1Zqv3qnW64/wcI6XcxpJSIuqr4FyszQBA5/et/LX7TH7cl9wEo
	+Mf3uWYEzn5q3iO/mqkKHVh3LxfYo3YeK1V3p2esa6u1LMZgg2hWCLGYcRsad73j
	+ydtvVXfisuT2QLC8BthA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=verbum.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797525737; d=verbum.org;
	mf=PHdhbHRlcnNAdmVyYnVtLm9yZz4=;
	rt=PGtleXJpbmdzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:jXM5M9ZHpr2lYkQ3cArpeY45i/GZUg1JD0UaKgVHuK4o1e3
	lbaMu3lE5jbGuAaYA9F8E1/eDFfbIxqg/AmRbwKtRgIoL2UaHI5H58UHK9VEEKFy
	NRnxPdY/DESQn6J6KQIee6W7eUViiSMgAUJpW6UHzGr0pGheYGCPLV2T15Wkn9DD
	ltAQZZvMLCecB/krO6Kk4hqiMZ6fAeR8PSfQMqIsgN/6sKXZMQikryvWlpQ3sLiC
	r2usaObJjA6VQslpgDkjlbtKPfXrl/iDv2G+oLtTWs3SCxFnI4nMtu0NcmAqzpCu
	e8+0pzwgxIlLDf6JhA6QA/Omku66l/LXofwy1dQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:x5aC4hfbBNhe+ugfRZqZuJNIzudEosa2TDBwP6vOWeE=:OdNpOxev1zOJ+8F2YolS0RDPqi3aNQxnxw827fcq53I=;
X-ME-Sender: <xms:6BAka9q-h2IB53BDhJpNqyaGyNocrc0kkKQwKqeTd8NscOLLlCc-qA>
    <xme:6BAka6fyysFKGYrCzkRKn3KcG0ErWYh-arzISHzFB5ZyIvdvhbIO72I4HroIa6d9C
    J6wLkjWgaR9D6ws7hFbGzt0bob1alMWhTXAeYoMwtUJO06YwK1N>
X-ME-Proxy-Cause: dmFkZTFncxdVCBCirX8+aPtUZJkq0P0N5omTNpnkF0LzU6r/WVnCsb55+BHXcUBxo/+/bC
    mxzEQuayFZ4S2CzlU+A/sRKoaOM2fSXN1leKgGvuWiaRSNL3nbNdRMl7VBQkvpWP2nDJPi
    x6dlzXEjTbo5bEqrK5cY+P8VMtib+lzsWyMTuJ8D38kEJoaUp/25Z5w64/8z6lh41fSk2N
    ksWJMPaufKUzEwI1cZYuKNi589HEbodiwLxpjP80XFSxKaTD8Z/wwJqKBsVqZhtB6RW765
    /ZjKX0vqrtbLu6sHbjwl0/yJvEVtmtYCZYKOI1wh78stOe6LleIYwi0LmAepnkINtRkMeb
    gjLxV42/++ULBEWpmq97EXqGSv/SABU7ro7VDJyjWxV+CDAp10korUnMWlVaHyo5vqT0Ep
    iiN2Z3nJEXQV+2D5tPJXIGYHompQqG36uiNkc0/IJ+u5skH3v2ORq+d4L8pBF7z4gew82H
    eG6at+SN285hIjcRDGLcX0JSy1Pl4lW9eQLFbcFQ8F9k1wpAFBoqRxYJX8cQK2XDqx8o0a
    UBol0RgLP6yzexl+8IEBGLsHUgrWbVf9fU721VbC5eyNdIoB2tB+QI8SQ4o8UraPodZDew
    BEQwZv8K09V7+2hTEYsPSnVQop1KySSgs3wsshTvbazdSTPPR8VONxAtJBmg
X-ME-Proxy: <xmx:6BAkax0fyec9Ht223OMVvCtcePspIuB8KsRYQFTpqlbHfWmtyJZCMw>
    <xmx:6BAkazdskVUCm4UTcRuJvmGFdjnkexwuCrMIb4NtxYpHusU3dppu0w>
    <xmx:6BAka7SDibexxBVyVHLp0dSJ8c-Lgd00UZHVom2uhHOj57ISszz1oA>
    <xmx:6BAka2kTPKcPKImW3RyCuGHXELwCvW-sHfZMCuQ4dGh5q48rnLKnGA>
    <xmx:6RAkaygF2FdA7F7o9isq6lVLRZrVPmceYeYBiaPZdlRPqj7XG39jhH4K>
Feedback-ID: ibe7c40e9:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id CB229780075; Thu, 17 Dec 2026 11:42:16 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AbFsQ7lifqes
Date: Thu, 17 Dec 2026 11:41:56 -0500
From: "Colin Walters" <walters@verbum.org>
To: "Josef Bacik" <josef@bacik.io>, "Andy Lutomirski" <luto@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Al Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi" <miklos@szeredi.hu>,
 "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Paul Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>,
 "David Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>,
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>,
 "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>,
 linux-api@vger.kernel.org,
 "LSM List" <linux-security-module@vger.kernel.org>, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-Id: <ac4bf50f-f44a-49a6-b49e-2cfd74b1cef9@app.fastmail.com>
In-Reply-To: <1797461358.2684fedb7c28@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
 <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
 <1797454996.4f95cbce3746e521@bacik.io>
 <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
 <1797461358.2684fedb7c28@bacik.io>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 17, 2026, at 10:31 AM, Josef Bacik wrote:

> That fails randomly.  If another thread forks, or somebody looks at
> /proc/<pid>/fd at the wrong time, it has another user.

Yes - this has strong echoes of https://github.com/composefs/composefs-rs/issues/106 which we hit with fsverity.

It was a pretty elaborate hack in userspace to deal with EBUSY...but I think that's saner than trying to add special case when a uid/process/thread created a fd.

In the other thread I suggested a model where actually the fd is "ownership transferred" to the kernel while the operation is ongoing. It doesn't help with the fork races; I think only O_CLOFORK or always running the operation from an io_uring fixed fd will do that. But it would at least mean accessing /proc/<pid>/<fd> would return ENOENT during the operation (or maybe is a symlink to -> unlinked?).

And yes, the complexity with both O_CLOFORK and io-uring fixed fds is it requires a more elaborate dance for the use case of passing it to another process (dup without O_CLOFORK or dup out of the ring) - but arguably, passing fds to other processes is actually the rare case, and should require more ceremony anyways - that could be papered over in higher level libraries.

But as long as we just document "you have to retry on EBUSY", it's not so bad I think.


