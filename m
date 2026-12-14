Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253077;
	b=r/nKRSMLmnMulzn+pQqWuaQBnc5CAPElJSFpI2G9K/d8UpgKfXq5Dk427LIzirzAOdDG
	 3lnVgV43lqa9DLd3zUFeR3tglR+fpqM3HDTVAp/aFCFesMaqoXUV0Z00/gXqpfeTK29oh
	 llxSJTNIYLHWCKTJHUMGL/8d7qxTlpUfS4KbEH+3F5ExY2kjKkcxAGpwbrKsUJYOyPUxt
	 F+OFkI+2+m660h/ICrLhsv/rMW4r8CzqgiAod5QqzDV/IRptL2MRy68vCm99WxnhT9Ehx
	 Z7sSw7WZK818HkYaWnUeXpdmaRjrFvV+UKdow+wyh1dHxU0L5TIO8H7mKJCRODiZ2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253077;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=G9l29YHheoRiMfZZb58auSmBwaKs5MTvQV7pU9tjtM8=;
	b=MWgwLu/nmDd1uEL1wFL+hDKkxu95zwTHSW2LQl9lQDaNd/CpfzPn4xUTi5tKytfj5/lv
	 UPP8GrxT5rbDP7171HpGIcJpkt3zLaxI8NSy6pOHH851PjPizIrWq81qOJroJfao06uUg
	 LXUOmwHvIJEbjsLwna+hmpMACo2p3NTzmZmc2IxsCsms5koBMLFRZTI/Ukx1ZYOXp76t8
	 qjtmkJUj7Pofe/s/HC+gZJxxYHmnleno1spH5EQAjZz7YPvnWJQ+3rnEwXt54veC55aJf
	 k9gOucXj7AVP2Ui6hb8WruPBGW2j62M/wWwxIJUpWzlArHHkUQo3eMtWv1Z7gvfl5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kBVjMNxr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C9cBlW+I;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kBVjMNxr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C9cBlW+I;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DB4606A331;
	Mon, 14 Dec 2026 12:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DB4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kBVjMNxr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C9cBlW+I;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kBVjMNxr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C9cBlW+I
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DADF72219E;
	Mon, 14 Dec 2026 12:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797253069; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G9l29YHheoRiMfZZb58auSmBwaKs5MTvQV7pU9tjtM8=;
	b=kBVjMNxrMMDKp3gVyCiwfmiFmt8xxEqNUlGgSxo2oIee6rctNkS99CW6WM54ZIMkQo5EmO
	1yGVN881RixLVWoi3enkTfG/J6bTkRfbUnS2d+TOIBggszpjB82ucv/0stDgqgqbo3ifHW
	JcybKkIHH0sJYQCyedzWHoVydGQ15CY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797253069;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G9l29YHheoRiMfZZb58auSmBwaKs5MTvQV7pU9tjtM8=;
	b=C9cBlW+I32RjvXvcf5uMjM/rZ3MOl8DPt+Ce0U27QQ3RshFzKN+KgXafrsqOWxDSdZ2nnq
	uZzez50koSUmOnBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kBVjMNxr;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=C9cBlW+I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797253069; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G9l29YHheoRiMfZZb58auSmBwaKs5MTvQV7pU9tjtM8=;
	b=kBVjMNxrMMDKp3gVyCiwfmiFmt8xxEqNUlGgSxo2oIee6rctNkS99CW6WM54ZIMkQo5EmO
	1yGVN881RixLVWoi3enkTfG/J6bTkRfbUnS2d+TOIBggszpjB82ucv/0stDgqgqbo3ifHW
	JcybKkIHH0sJYQCyedzWHoVydGQ15CY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797253069;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G9l29YHheoRiMfZZb58auSmBwaKs5MTvQV7pU9tjtM8=;
	b=C9cBlW+I32RjvXvcf5uMjM/rZ3MOl8DPt+Ce0U27QQ3RshFzKN+KgXafrsqOWxDSdZ2nnq
	uZzez50koSUmOnBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 771D013353;
	Mon, 14 Dec 2026 12:57:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HJBtFM3nH2tPXAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 12:57:49 +0000
Message-ID: <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Date: Mon, 14 Dec 2026 13:57:49 +0100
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
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Martin Belanger <martin.nvme.dev@gmail.com>,
 Eric Biggers <ebiggers@kernel.org>, Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
 <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.00 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[20];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.00
X-Spam-Level: 
X-Rspamd-Queue-Id: DADF72219E
X-Spam-Flag: NO

On 12/14/26 12:33 PM, Martin Belanger wrote:
> 
> 
> On 12/14/26 03:33, Hannes Reinecke wrote:
> 
>> Well, yes. But what I meant here was: we only need access to the key
>> material during DH-HMAC-CHAP runs. So in the controller structure
>> _any_ reference to the key will do, be it a 'struct key' or a key
>> serial. When using the key serial the key has a completely independent
>> lifetime from the DH-HMAC-CHAP usage; whether that's good or bad
>> depends on the use case and the current policy, I guess.
>>
>> But I'll be reworking the key handling mechanism anyway; Eric Biggers
>> pointed out some issues with the current handling.
>> So current plan is to 'duplicate' keys for controllers (ie not just
>> keep a reference to the key but an actual copy). That allow us to
>> work on abstract keys (ie keys without a keyring), and each key
>> can then be revoked/invalidated when the controller is reset.
> 
> Hannes,
> 
> Let me describe a use case, to see how you think it should work.
> 
> A user keeps all secrets and keys (KX-HMAC-CHAP and TLS) in an
> external KMS. All hosts and storage arrays get their secrets from
> this KMS. The user changes the configuration in one place only: the
> KMS.
> 
> On the host, nvme-keysd reacts to a change in the KMS. It fetches
> the new secret and updates the key in the keyring (keyctl update).
> nvme-keysd does not know which controllers use the key.
> 
> When should the new secret take effect on the host?
> 
> I think it should take effect at the next authentication of each
> controller that uses the key, e.g. at the next reconnect. This is
> how TLS PSKs work today: nvme-tcp looks up the PSK at each connect
> of a queue.
> 
> With a copy per controller, it depends on when the copy is taken.
> If it is taken once at connect, a reconnect uses the old secret. If
> it is taken at the start of each authentication, a reconnect uses
> the new secret. Which one do you plan?
> 

Yeah, that's the problem with the dhchap keys; host and target 
implementations have different lifetimes. For the host implementation
the current model of using (and updating) keys by reference works
nicely, but for the target implementation it doesn't:
We can't update the per-controller keys, we can only update the
host keys from which all controllers derive their keys.
The only chance we have to get to the per-controller keys on the
target side is via debugfs, and I'm not sure if we should do that
for normal operations.
So if have no good way of invalidating the generated keys for the
target implementation, and we either risk of invalidating keys
while they are still in use or not invalidate the generated keys,
causing issues when lookup up these keys.

Hmm. But maybe we can make the generated keys _not_ show up during
lookup (ie disable the SEARCH attribute), then we can leave them
as they are and wait for the last reference to drop.

Let me check.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
