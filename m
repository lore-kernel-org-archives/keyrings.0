Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684050;
	b=xVH8rLPOqRufbyPgI1qxnb0CWigTX7DgxbRJEnuK3y4ftfR1ppoQVxnWpCPkpnDZkilR
	 wFbh/iW60RlTRrkzEQqYRPdaKsUgjuQStqyCJIApCP/oK5lhK6lJrbH4XUwuRDzOw69bf
	 99iVG+7Y2HFCx9vssk1ieCKakEOfHxTpKZXYc+2+nFog+cxQF3wNAQirEHXA8/UC2I9ms
	 kaIlqVf1jXvqPDfhMxvo07275QMY3AXEaARBOXALKj8FH3+ehQonGH67yGwzdllOwrpK4
	 w3AL8/ERajeMGmfLH9+liRkP5387boakdo/30m3UIh5ysuQsSS058+Ssw6msiZJ+yGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684050;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=zuFrdRIb9MLaYmMbW1H2dtQs/7/kjbTb1mWGluC2xDU=;
	b=s/pvZA6lTS92IovPflNgt6tmcmq2OIiHtrmcNXMq7AUCiOyNXstAWFO7nv0cus09dWiH
	 XtEWjgami5oAqhNXGVl0E1tdeDeTqx01WdWzicy4JgWnIpA1w9mS6J4RPWbwcqhCKzVEe
	 3R02tUBMC3c8b08oq3zZRTTWW3HTgLhxLBAsr0AWRb99BDmgORgJFA0gGHkaDkkDEkwbe
	 ebux/iMBgB4T/wpbHCFi9NyS4JO4VZCIJ4UI87HEFric8YFskKKurwgSM78OhNrOM6+ng
	 ZYfSWtJdB0O4Ug9Tq5I2bziXe7rF/XO3FMVe+nexG5/JxnNEZYCTglsfLJwstgGMRNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gbKhK3eV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/ZjKKBeL";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gbKhK3eV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/ZjKKBeL";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DED606A32F;
	Sat, 19 Dec 2026 12:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gbKhK3eV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/ZjKKBeL;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=gbKhK3eV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/ZjKKBeL
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0032A22253;
	Sat, 19 Dec 2026 12:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797684041; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zuFrdRIb9MLaYmMbW1H2dtQs/7/kjbTb1mWGluC2xDU=;
	b=gbKhK3eVGJ4s2ZtctLwvGt2OlK+D5rDwVK/ysP72COrx12AUr30cEhiyNmI0FlH99pj9+l
	Fb0bDdKXq8lNUdnMQO8zJlBRgY/aYbj1tMdNM0UTdfJzWvazZyHcsdgEjdlGa1F4Q4IoqX
	D9xnv2HMeX4JKhknqhSj7xjbSOLktAI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797684041;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zuFrdRIb9MLaYmMbW1H2dtQs/7/kjbTb1mWGluC2xDU=;
	b=/ZjKKBeLgJtA13pSH5QV0QZl6POJXrUB8hVkPWhDFS5eHd6JFp8GnjPkaxS2GmXKi87sVE
	ioJJEoNc6n1KTmBA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797684041; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zuFrdRIb9MLaYmMbW1H2dtQs/7/kjbTb1mWGluC2xDU=;
	b=gbKhK3eVGJ4s2ZtctLwvGt2OlK+D5rDwVK/ysP72COrx12AUr30cEhiyNmI0FlH99pj9+l
	Fb0bDdKXq8lNUdnMQO8zJlBRgY/aYbj1tMdNM0UTdfJzWvazZyHcsdgEjdlGa1F4Q4IoqX
	D9xnv2HMeX4JKhknqhSj7xjbSOLktAI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797684041;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zuFrdRIb9MLaYmMbW1H2dtQs/7/kjbTb1mWGluC2xDU=;
	b=/ZjKKBeLgJtA13pSH5QV0QZl6POJXrUB8hVkPWhDFS5eHd6JFp8GnjPkaxS2GmXKi87sVE
	ioJJEoNc6n1KTmBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D807E1363A;
	Sat, 19 Dec 2026 12:40:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id s2VIMEd7JmvQUgAAD6G6ig
	(envelope-from <hare@suse.de>); Sat, 19 Dec 2026 12:40:39 +0000
Message-ID: <81c98d2a-3f72-43bd-b061-ec21a95fb00c@suse.de>
Date: Sat, 19 Dec 2026 13:40:39 +0100
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
To: Jens Axboe <axboe@kernel.dk>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>,
 Ben Boeckel <mathstuf@gmail.com>, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
 <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.79
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	ARC_NA(0.00)[];
	TAGGED_RCPT(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[22];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[lists.infradead.org,vger.kernel.org,dell.com,gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Level: 

On 12/18/26 4:54 PM, Jens Axboe wrote:
> Will you stop respinning ours after spamming with a v11?
> 
yes, sorry.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
