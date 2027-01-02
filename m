Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901380;
	b=To7R5BiUDfrGZWYpgALN6YB3d55CcBvXlBU1q2U4kNzvQIKN/uYKmHH+/+OX+G0jiWGA
	 BbO4H85am7Bu/JbF1ooyP0k7xaAd9ZgHbF6DnaBWBH6zsvqTX4wtgIVsetia0nNptOTlV
	 vD/oW5W3gUDTF/vOjI1HOeaQxHxzJlGY+YCq4UgqUsvtGZxpU54OLST9mc2mGO+vmpnMy
	 D0WGQukyeUXDAfR4oNTyzaqgL+u9t3UNCuF17xY/P914jkV8n1Mv+HRp10jRcuVbWkiv8
	 OYkwEce77Z53LvmHmY0F06Axe8GUqpff8/3FPTncP33wt4CPVgkhjJ6PNqcfSL4DBHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901380;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uInOXn7DGyBAQVJHFinqlCMcrOtV5zNyY3rcvFoVywI=;
	b=OB0/ptF+Ln46RlP521zjOoXOqn5u7E1Qqg2jkxalqgJJ6jVa8p+tZpn5sbu1A+spzXdw
	 8TGNymhkB0yhdrbBpyWZbN1QhODPrtEkFJGvv7Tai0SRdK7fa3kxitg4tnNXvNDDQiEyI
	 cst6fRw9a+SOaF3IBzUgMIsRRsOsjjskTGAQDaEh4AkJWLNy9IF4lV9S6cvcQPTtGgVXX
	 9YmQnl0FGdvcDQVopP6Y7tucfTIcopYjntEecEIWLBgxqYCZe5Gm7ymqVwwMG2k/G/UpY
	 ArUbnpDhsqM7BC0R3ZDWXwwwHA5Jrv4I/Zg0XorH0YaOW11D9vE7AjvRJH81ASeizoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFOgJUES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 750F2606A31F;
	Sat,  2 Jan 2027 14:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFOgJUES
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B87631F000C4;
	Sat,  2 Jan 2027 14:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901380;
	bh=uInOXn7DGyBAQVJHFinqlCMcrOtV5zNyY3rcvFoVywI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SFOgJUESyYQTf2O+45AgJoY8oXXgLESUzOgzYUPipccJ/GRn0KSKuxpVj9WqHwDnE
	 6kM9fmNvFOa+WljItiFSWXG1CPHn2pPyOUad8M16GxhqSLzpAdo720Y8itaBVBNtek
	 ISx5RKluRt4xrVz9JPZ7ISTPaWPxyxotdPh2FqQtuzZy+HktL9xZZ/R0yW3/RjG4Za
	 Dv2fqjkP+o7GmoCNL0uPnjYH/H2ZMW6CreMp5P1xe1A5xDJmk/ypT/xIB0aJH6pglx
	 F+dKwrtukUOYGqfbDyqIyZyZ6ImrpadLbXpJpLyYrwZTeFaG3PZJlP4l1Mv4ht8FGn
	 S37GvCl1W3/Dg==
Date: Sat, 2 Jan 2027 16:49:36 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Laurent Bigonville <bigon@bigon.be>
Cc: dhowells@redhat.com, keyrings@vger.kernel.org,
	Bastian Germann <bage@debian.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2] KEYS: DH: Fix KDF parameter layout for x32 callers
Message-ID: <azkOgLsKWrsxW0wf@kernel.org>
References: <20270102135602.21318-1-bigon@bigon.be>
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
In-Reply-To: <20270102135602.21318-1-bigon@bigon.be>

On Sat, Jan 02, 2027 at 02:56:02PM +0100, Laurent Bigonville wrote:
> keyctl(KEYCTL_DH_COMPUTE) with KDF parameters always fails for x32
> processes, typically with -EFAULT.
> 
> struct keyctl_kdf_params contains two pointers, so its layout differs
> between 32-bit and 64-bit userspace. ia32 tasks enter through
> compat_sys_keyctl(), which converts the structure, but keyctl is a
> "common" entry in syscall_64.tbl, so x32 tasks enter through the native
> sys_keyctl(). keyctl_dh_compute() then copies the 44-byte x32 structure
> as if it were the 56-byte native one, and the two 32-bit pointers are
> combined into one bogus hashname pointer.
> 
> Use the compat handler when in_compat_syscall() is true, which includes
> x32. Plain DH computation is unaffected, as struct keyctl_dh_params only
> contains 32-bit integers.
> 
> This was noticed through the keyutils test suite, whose
> keyctl/dh_compute/valid test fails in the Debian x32 builds.
> 
> Reported-by: Bastian Germann <bage@debian.org>
> Closes: https://bugs.debian.org/1159840
> Fixes: f1c316a3ab9d ("KEYS: add SP800-56A KDF support for DH")
> Cc: stable@vger.kernel.org
> Signed-off-by: Laurent Bigonville <bigon@bigon.be>

Yeah, I mean there's a good commit message there, and often AI-clause is
used as excuse for not thinking things through, so let's not spoil this
with that nonsense:


Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

General advice for any AI assisted work: because the change is a speed
run, writing a proper commit message compensates with the "slow walk". I
feel that here the balance is right.

If really wanting to do things with precision, I would always delete the
prewritten commit slur and write my own story based on the code change.
It helps with the blind cognitive spot, and then things actually add
up in quality...

Br, Jarkko
