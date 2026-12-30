Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667401;
	b=Dmv6rl9XEqshTEL8nIKpji080jdWiEkQOQFmFyaypMIKn3vR6QRIphH1s7YWg5adOMm6
	 8A84/CIY5fwz/28LECvDTE92IoB1/FjdFRoVWNHmrpgL1IJLVSdTKnZ4BGrXSZg5FmQt6
	 BCz1eU8Nsl4+jVeMueLl67bapVuGvI0LXnIHmm0opf1QgfGZB5M8tBLRhuU35nhDN5pv1
	 BZWAHdmJSevX/Q7Pco1JBB2bNj6BH5AixsPt+DC3FJKoRMHBHcpH0yIUd/HhDqPyyUdQA
	 5JKVqjDdh4WtcYHiA2y5yPWmN8rLDyJrin/PxhS2+83+GMJWFZMnwU5/N+89dnqwVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667401;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fhZRqkozkKSStpSGwUj6D+hiKxMkI3CK8q82CxRRvPk=;
	b=2dPY7YxLRrPSKta9IQ5oxyNtOwEWKm25SvYHINGat2aurKBdWLgjb5DtSIPaUa4EThBj
	 VmxAlTLQLCgrVSXMw5V8kldxQI5dCb8AclqIk/TsD/YaDmYynQRQTx7V6bUVizkro1aL9
	 OnE7PWsElC9qwG2SoLcTgcMQcVJiRgBPd90eBvBGHRqFeetDtPteKfaliexdHO3wBpq9g
	 y1kaf8i49bz8sfcGF2cWBgw9Yn2uHJuLbNbi38UL2Vbhw2N4GQzvxoxdJmi1L6942W7nk
	 ZwzIVPrkvOOlpu0hK+wRLQidxCpXIaOMLYgYBpyrKb3FslYZewa5qWU3NDbHMCQ4a6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmhk12CH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 64FB6606A31F;
	Wed, 30 Dec 2026 21:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmhk12CH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7C10E1F000DA;
	Wed, 30 Dec 2026 21:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798667401;
	bh=fhZRqkozkKSStpSGwUj6D+hiKxMkI3CK8q82CxRRvPk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fmhk12CH3Qyu++1CmUFGC4Nyjt7DoL5rdYFChMNis4jjItuRNJs0Otu9CpkIHPKpt
	 NY67EqfCgxR7Sg4v7jrJ+SdnTWp78vOa3nmkxipDdv5/IyMKzkXTOHOHYz6njf1xRJ
	 HjnYvBpLfBsb/MrjIBB03t2kRu/3gqd73/yjyKWcdRiO5yoeekBoclVyr3gEj4Gf5V
	 AdsREoiGc0g75753x6Q3dnaxHMwpo+Z2mx4MoRk850Gv0nBek7D0PaSfBQTDSMHFHm
	 vCVKHaOc3fFXvFgEtIXZBotJU70S3EiVC4rx77AuMHIgPcIkk73r0jmhtar/0teKNw
	 JVqRbqRDatZWA==
Date: Wed, 30 Dec 2026 23:49:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Lee Seong Hyeon <ihopenre@gmail.com>
Cc: dhowells@redhat.com, paul@paul-moore.com, jmorris@namei.org,
	serge@hallyn.com, keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] KEYS: limit the total search work while listing
 /proc/keys
Message-ID: <azV8hZp3mq2hXsoD@kernel.org>
References: <20261230131743.1916-1-ihopenre@gmail.com>
 <20261230131743.1916-3-ihopenre@gmail.com>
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
In-Reply-To: <20261230131743.1916-3-ihopenre@gmail.com>

On Wed, Dec 30, 2026 at 08:17:43PM +0700, Lee Seong Hyeon wrote:
> For each key that its possessor may view, proc_keys_show() searches the
> keyrings of the reader to find out whether the reader possesses the key.
> This happens with key_serial_lock held. Keys that the reader may not view
> produce no output, so the lock can be held over any number of them.
> 
> The limit on a single search does not help much here, because it applies
> to each key separately. With 130 such keys and a large tree of nested
> keyrings, reading /proc/keys still took more than a second in a VM with
> 2 vCPUs, and nobody else can allocate or look up a key during that time.
> 
> Share one limit between all searches done under the same key_serial_lock
> section. Once it is used up, only keys linked directly to the thread,
> process or session keyring are still recognised as possessed. The others
> are listed only if the reader may view them without possession.
> 
> With this change the same read takes less than 10 ms.
> 
> Fixes: 06ec7be557a1 ("[PATCH] keys: restrict contents of /proc/keys to Viewable keys")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

So these changes IMHO are not a bug fix.

The changes kernel to a different kernel, which does not have that
particular regression but changes uAPI behavior. LLM eager fix would be
probably appropriate term for something like this.

Honestly I don't know how can a problem that can be stated in a single
sentence becomes a novel in these commit messages...

Br, Jarkko
