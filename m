Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498080;
	b=YmDHongEYtrwR1bI+upjdteqSn/3ZznwRwbAg9MXHLxULZVq8SJ7L+OfAI2y5LTTdwWZ
	 +Tp1+ExShL1a2aOzJ4PLSDfF2l3oSy8dBmwLz/rfxm118/+3qMUKiU7aB/bxUE0Bv4kCS
	 PuPuVJKek13INDTbKU44k7jjEcS+hgGka27KilbXyZaj5dYeWmd7Y/KCVAge+bIOq3ZX4
	 bfkQcu3d4ReFDo/cZruHqEp6q06DmeyLgksb5Ct9jYWtjJE7ELPYeeBoc6CZd3zrH/w9N
	 O+DSaQQKV4LPGIzC67UlQNoxr197OLBEJdr56N33l0ZtOSJ33KvLDabZ0kH5yWfBmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498080;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=vTxIt+Z/Qby1qba7fCH4pbO6ijGLEMQKWJ2Hwt0VGfXxaywFj60ZvS/TxbE4T55hxPg7
	 ggng4sWb/Mty1tXFhctZ1Qu7q4Wb7VYujea7xlvmzMugEBinC7LXLmu/gXp2QM4DbMt2Y
	 efs/S3MYS81oyV04ufw6wo5JCEOHCNzj3tZj6U3V8gHWc+WfDS7PcwYnpr9m7xXX52SUE
	 7TWbRlkx7DbNfWGByQ0evN47JU9TGZhzc66Lj1RxakOpvzwTdokXCiGmfqxgy9YmKwqXa
	 C/GvQlShqPTWNv5C9lt1NETTIOhhll9SHstPYt0ycwx9u2gV6Ka2PAXWJDuJ2p+s5bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pJCrunw1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vrNSxA22;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pJCrunw1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vrNSxA22;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EDA606A31D
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 09:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pJCrunw1;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vrNSxA22;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pJCrunw1;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vrNSxA22
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 04C0A21F7E;
	Thu, 17 Dec 2026 09:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498054; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=pJCrunw1e4j/MemDqg5klAnOcPlcQm8Hlf+CtgTHzeVhrukhdfBuN0qYToNKIT17KmjE9a
	nBLWPvMtvU40RElZmfc8FJe6n2UeWCiXpWE3ys1Of9iS3Lc6NmbkvnQw3OFJF42vlOldmJ
	23SpQH1rcfH9oEP5tfSgVR9OB/V2LSE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498054;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=vrNSxA22rZa+XrtHgSEMkQkdGcV7izgvWNPv2yzWczw6k+6ZKH7/EU5yn81GOkgbuFb8vp
	RDjUj94A7cSyInCg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=pJCrunw1;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=vrNSxA22
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797498054; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=pJCrunw1e4j/MemDqg5klAnOcPlcQm8Hlf+CtgTHzeVhrukhdfBuN0qYToNKIT17KmjE9a
	nBLWPvMtvU40RElZmfc8FJe6n2UeWCiXpWE3ys1Of9iS3Lc6NmbkvnQw3OFJF42vlOldmJ
	23SpQH1rcfH9oEP5tfSgVR9OB/V2LSE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797498054;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=947x3OkGCUMrItBJZbtLm6LuKC47//rBLr7Mht2ZhtY=;
	b=vrNSxA22rZa+XrtHgSEMkQkdGcV7izgvWNPv2yzWczw6k+6ZKH7/EU5yn81GOkgbuFb8vp
	RDjUj94A7cSyInCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7468513408;
	Thu, 17 Dec 2026 09:00:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id IZhSFcSkI2vVQAAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 09:00:52 +0000
Message-ID: <79771f3c-92eb-4ec7-af5b-c89866c744df@suse.de>
Date: Thu, 17 Dec 2026 10:00:51 +0100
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
Subject: Re: [PATCH v10 03/11] nvme-keyring: drop nvme_tls_psk_revoked()
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-3-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273532@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273532@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: 04C0A21F7E
X-Spam-Flag: NO

On 12/16/26 5:49 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] nvme-keyring: nvme_keyring_validate() omits key_is_positive()
>    check
> - [Medium] nvme-keyring: missing inline on nvme_keyring_validate() stub
> - [Low] nvme-keyring: commit message omits material behavioral changes
>    in diff
> --
> 
> commit 856911fac17ae68b9a4aa0ce910efdda771ceaa6
> Author: Hannes Reinecke <hare@kernel.org>
> 
>> nvme-keyring: drop nvme_tls_psk_revoked()
>>
>> Replace nvme_tls_psk_revoked() with the built-in function key_validate()
>> and implement nvme_tls_psk_validate_key() to separate lookup from
>> validation of TLS PSK keys. With that the original nvme_tls_key_lookup()
>> function can be dropped, and callers should key_lookup() followed by
>> nvme_tls_psk_validate_key().
>> It changes the return values of ->tls_err to carry the actual error
>> codes from key validation instead of the generic -ENOKEY.
>>
>> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> 
> [Severity: Low]
> Should the commit message mention the other behavioral and API changes
> in this patch?
> 
> The diff also enforces key->type == &nvme_tls_psk_key_type in
> nvme_tls_psk_validate_key() and remaps -EKEYEXPIRED to -ENOKEY, adds
> nvme_keyring_validate() and nvmf_parse_keyring() to validate
> NVMF_OPT_KEYRING against key_type_keyring, and adds -EKEYREVOKED to
> nvmf_should_reconnect().
> 
>> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
>> index 04dc2f6007f25..cd86cb74d1aad 100644
>> --- a/drivers/nvme/common/keyring.c
>> +++ b/drivers/nvme/common/keyring.c
> 
> [ ... ]
> 
>> @@ -246,6 +244,21 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
>>   }
>>   EXPORT_SYMBOL_GPL(nvme_tls_psk_default);
>>   
>> +int nvme_keyring_validate(struct key *keyring)
>> +{
>> +	int ret;
>> +
>> +	if (IS_ERR_OR_NULL(keyring))
>> +		return -ENOKEY;
>> +	down_read(&keyring->sem);
>> +	ret = key_validate(keyring);
>> +	if (!ret && keyring->type != &key_type_keyring)
>> +		ret = -EKEYREJECTED;
>> +	up_read(&keyring->sem);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(nvme_keyring_validate);
> 
> [Severity: Medium]
> Can nvme_keyring_validate() accept an uninstantiated keyring?
> 
> nvmf_parse_keyring() looks up the keyring directly via key_lookup(),
> which can return a key in KEY_IS_UNINSTANTIATED state, and
> key_validate() only checks flags and expiry rather than key->state.
> 
> Once stored in opts->keyring, nvme_tls_psk_refresh() can insert PSK
> keys into keyring->keys via key_create_or_update().  If instantiation
> fails, key_gc_unused_keys() skips keyring_destroy() on non-positive
> keys and leaks the assoc_array nodes and key references.
> 
> Checking key_is_positive(keyring) avoids both this leak and a data race
> if keyring_instantiate() later calls assoc_array_init() without
> keyring->sem.
> 
> In this patch, nvme_tls_psk_validate_key() has the same omission,
> though it is fixed later in commit "nvme-common: Separate out keytype
> 'psk'".
> 
Fixed with the next version.

> [ ... ]
> 
>> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
>> index ab8971afa9734..5db12c4de1b07 100644
>> --- a/include/linux/nvme-keyring.h
>> +++ b/include/linux/nvme-keyring.h
> 
> [ ... ]
> 
>> @@ -34,9 +35,13 @@ static inline key_serial_t nvme_keyring_id(void)
>>   {
>>   	return 0;
>>   }
>> -static inline struct key *nvme_tls_key_lookup(key_serial_t key_id)
>> +static inline int nvme_tls_psk_validate_key(struct key *key)
>>   {
>> -	return ERR_PTR(-ENOTSUPP);
>> +	return -EKEYREJECTED;
>> +}
>> +static int nvme_keyring_validate(struct key *keyring)
>> +{
>> +	return -EKEYREJECTED;
>>   }
> 
> [Severity: Medium]
> Is inline missing on this stub?  When CONFIG_NVME_KEYRING is disabled,
> translation units that include linux/nvme-keyring.h without calling
> nvme_keyring_validate() (such as drivers/nvme/host/tcp.c) will emit
> -Wunused-function warnings and fail to build under CONFIG_WERROR=y.
> 
Added an 'inline' statement to the next version.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
