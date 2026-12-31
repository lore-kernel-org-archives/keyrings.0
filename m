Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678266;
	b=fZSRtILsX5i7NYNdthiPYw5222gtXnzjBWYyZmS91/SGyBQE+RgLm6phgiu7r/9VRzLV
	 8IVmBXyQBEWqjnKK6shQ99jkNaOOk3tDy49QbsImPAFLQ6ChTPzYjCzThfegUsHeWYAVi
	 41fMfdwLhyET+DUeWmivSYWbMa71E1xESAPfYCnJZ+92Kxb1bgRguWLfkp7xwqV6wWxwL
	 VLv1l05wx+1ZtAFhODKI46OWP/tmeQmLi6VCneRn2t6xMhJatNON5IaOa4gVGzKHK3D3L
	 uE3tphOucjNLaBm47V956buDwm9OO/Rd9QE7DERugGUR6rzZvMs58AYSwICNxXYAtpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678266;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MgU92u+t79IgGagru8NjDFVOgOYXuf0eAnueoXqOcPk=;
	b=Vj5hsjeZtupMv2gz3TgoC+RRbEaQWULrSliBx5S9q+Yffsj/Jmsv6YdNhBR3N8nOTDpq
	 z9/XZMKci5J3qRHat+qaM3Oc+YQyNMo3oU/pOlc8lwio2ceRnp5NPKImuobhKdEQ70m2P
	 AhcC8G3+ktz1AaiuAjG0t+9HzYoJ4u4EfpIm79Tad+zjn+HKypPyW1pTP/m3YrnI8BRtP
	 8ur0oDdyomGaoLN8M4+VLBChj4IYO4MNDrZCNsNj3f1vH3GWVX+x/hgT6DJSRTsdOUFXL
	 ci5R28Wzx4Hcoq4YvksJ1+rq/QUhLd9U4w4itnAnrX/QtDzWnniud6Oe48+FENhV5xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTRl01KT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D4290606A31F;
	Thu, 31 Dec 2026 00:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTRl01KT
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E15571F000DA;
	Thu, 31 Dec 2026 00:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798678266;
	bh=MgU92u+t79IgGagru8NjDFVOgOYXuf0eAnueoXqOcPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FTRl01KT6SXqAWkllfMB5SxsUp/GdfXTIEdLp0PYAuL2C2Ednt9s9mmVYgr4GXYYP
	 O8Jdl30qc1/oNzarnmszp+KPo751aREYT52aVAOAqL6s9kmPt/ooG4BsZ95h1wUQiK
	 hhJ77AoNzgDN/J8iKykIKwbwz95sRpGxOwyHeI0PQLqNRuAjHJPmBv6luD+dPFDwP/
	 Bt5jY+cCseEW3t1MU+uvlTsSxqq5R7eWEPL4h53KzZt1K74WsKh6ePC2wgwfXqT9Vl
	 XWKX6WwHVnvevF7/ivdJ1h3KpGk5xedE0oHRJGHjKlrFyK5+ALDaFlkuuHAy17aiMl
	 JId+jISwdAUKQ==
Date: Thu, 31 Dec 2026 02:51:02 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: dhowells@redhat.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] KEYS: limit the total search work while listing
 /proc/keys
Message-ID: <azWm9gaySBWm92wE@kernel.org>
References: <20261230131743.1916-1-ihopenre@gmail.com>
 <20261230131743.1916-3-ihopenre@gmail.com>
 <azV8hZp3mq2hXsoD@kernel.org>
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
In-Reply-To: <azV8hZp3mq2hXsoD@kernel.org>

On Wed, Dec 30, 2026 at 11:49:57PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 30, 2026 at 08:17:43PM +0700, Lee Seong Hyeon wrote:
> > For each key that its possessor may view, proc_keys_show() searches the
> > keyrings of the reader to find out whether the reader possesses the key.
> > This happens with key_serial_lock held. Keys that the reader may not view
> > produce no output, so the lock can be held over any number of them.
> > 
> > The limit on a single search does not help much here, because it applies
> > to each key separately. With 130 such keys and a large tree of nested
> > keyrings, reading /proc/keys still took more than a second in a VM with
> > 2 vCPUs, and nobody else can allocate or look up a key during that time.
> > 
> > Share one limit between all searches done under the same key_serial_lock
> > section. Once it is used up, only keys linked directly to the thread,
> > process or session keyring are still recognised as possessed. The others
> > are listed only if the reader may view them without possession.
> > 
> > With this change the same read takes less than 10 ms.
> > 
> > Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
> 
> So these changes IMHO are not a bug fix.
> 
> The changes kernel to a different kernel, which does not have that
> particular regression but changes uAPI behavior. LLM eager fix would be
> probably appropriate term for something like this.
> 
> Honestly I don't know how can a problem that can be stated in a single
> sentence becomes a novel in these commit messages...

It comes down to this:

	Reproduce does not verify a bug fix.

It only verifies that the changed kernel tree does not carry the a
bug that reproduces with the reproducer.

Do you disagree with this?

Br, Jarkko
