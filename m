Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503383;
	b=Wty0k9fHK9JJMIVlcjGdCBRY9q2sujQNcXivpSy8Uab5ZKdV1U7i8+3Kq+QKi6gtjH7U
	 ceN7v6eAdMx5XQS5bAnmTT17V6Wj87Eos0QDMWU5AIsWEzDL/ICI7odG3yzhSWm+xKaSa
	 qiXo7L7csYeb+pmU+G4/3tkjGyCa3tnNh+PgFfCQiEj/Cy/5+9fQBdePyB1ZyzSK3XeFO
	 4NKPzCCIHl6DcZ3FCy89LzDez//qBBtU+VPCQymJWx6Sk11EVN6Xrtw97jzEDpxtk4Ygg
	 7nR/JGloPeiw7gDKUDLIoWNKQjrSr5EuerCRRfypraC7d/Q2DibxoUhutp87SQfFf0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503383;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=NAYRgLZ2C8AcUd6WDFIzdL31hDFhVdbNRS6WWqnp22c=;
	b=L0qQ5zKfRZsUSulwaDGjfYNDmMWeSCHnxIPZXdA4uRY9qmE6obQ2ImXzlx4xQcNsMi4S
	 rQVi0I8b6ztMCtjmpjjCyTlGoq+VSCL8hjqu/YmhhEcJZBv3G/bPG+APBIuOWZJiH2iw4
	 H+KVmfmI9sTzcF82fPW4sPMOG+WM1wQRCyVGkgCrCfMtJAUqQGkM46L0OIWOf9GSMdaxK
	 jNMIDd3Ru4vd3T3IcLtVsxshjdqQ04A3+uthD0cKP4LVsx8bvMZjMmlxrdUkVZdhmY7+9
	 xpvKk9QZ1IKDJvL1oabsoQDpWE9Wg6x3Nu+B5G3blpDEpnZj+1N9ISjksOAEe59gFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b3vqUYHW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qQLlHy9B;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b3vqUYHW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qQLlHy9B;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2D4606A31D
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 10:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b3vqUYHW;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qQLlHy9B;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b3vqUYHW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=qQLlHy9B
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 71C181FF87;
	Thu, 17 Dec 2026 10:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797503380; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NAYRgLZ2C8AcUd6WDFIzdL31hDFhVdbNRS6WWqnp22c=;
	b=b3vqUYHWzDWpxSsB21E58xkHfihUSXKS0N/K7oIQEYxBTgL5zAZFdn9NvOSpuT5snU+ILu
	6azJ9FSHYbJK7yh9BMPR5KfUaYsSVnapF9RfbR2N1TIUnlvu0Jg5MNAN6sxq2Hx604n7JI
	MTMCqic+QuIBBbR3JzMyL7k+gFNamd0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797503380;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NAYRgLZ2C8AcUd6WDFIzdL31hDFhVdbNRS6WWqnp22c=;
	b=qQLlHy9BpmOHJ2y8rcdjZdWknRsHvtTMmfHFKxUvMFxi5r+0hbLWiwAKSeVVof3z4/KeaE
	0BqsfRWg7T0SdeBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797503380; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NAYRgLZ2C8AcUd6WDFIzdL31hDFhVdbNRS6WWqnp22c=;
	b=b3vqUYHWzDWpxSsB21E58xkHfihUSXKS0N/K7oIQEYxBTgL5zAZFdn9NvOSpuT5snU+ILu
	6azJ9FSHYbJK7yh9BMPR5KfUaYsSVnapF9RfbR2N1TIUnlvu0Jg5MNAN6sxq2Hx604n7JI
	MTMCqic+QuIBBbR3JzMyL7k+gFNamd0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797503380;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NAYRgLZ2C8AcUd6WDFIzdL31hDFhVdbNRS6WWqnp22c=;
	b=qQLlHy9BpmOHJ2y8rcdjZdWknRsHvtTMmfHFKxUvMFxi5r+0hbLWiwAKSeVVof3z4/KeaE
	0BqsfRWg7T0SdeBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DB44413408;
	Thu, 17 Dec 2026 10:29:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fi5iMZO5I2uDHwAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 10:29:39 +0000
Message-ID: <19cf60b9-53a8-4cc6-88d2-800df9e98806@suse.de>
Date: Thu, 17 Dec 2026 11:29:39 +0100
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
Subject: Re: [PATCH v10 08/11] nvme-auth: switch to use 'struct key'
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
 <20261216-dhchap-keyring-v4-v10-8-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273536@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273536@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Flag: NO
X-Spam-Level: 

On 12/16/26 5:51 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] nvme-auth: NULL deref on revoked key in
>    nvme_auth_transform_key()
> - [High] nvme-auth: nvme_auth_init_ctrl() fails on optional NULL secrets
> - [Medium] nvme-keyring: excessive KEY_POS_WRITE/SETATTR on generated
>    dhchap keys
> - [Medium] nvme-keyring: global keyring lock contention and GC storms on
>    dhchap keys
> - [Low] nvme-keyring: dhchap keys in nvme_keyring slow linear TLS PSK
>    lookups
> --
> 
> commit 98697dedbf683b82435a89b4490e264f0f264335
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-auth: switch to use 'struct key'
> 
> This commit converts NVMe DH-HMAC-CHAP authentication on the host and target
> from using internal struct nvme_dhchap_key objects to kernel struct key
> objects of the 'dhchap' key type, and drops the unused nvme_dhchap_key
> helpers.
> 
>> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
>> index 308af3d7c7383..0a474b8e621fe 100644
>> --- a/drivers/nvme/common/auth.c
>> +++ b/drivers/nvme/common/auth.c
> 
> [ ... ]
> 
>> @@ -329,28 +273,65 @@ int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const char *nqn,
>>   		pr_warn("No key specified\n");
>>   		return -ENOKEY;
>>   	}
>> -	if (key->hash == 0) {
>> -		key_data = kzalloc(key->len, GFP_KERNEL);
>> -		if (!key_data)
>> -			return -ENOMEM;
>> -		memcpy(key_data, key->key, key->len);
>> -		*transformed_secret = key_data;
>> -		return key->len;
>> +	down_read(&key->sem);
>> +	if (key_is_negative(key)) {
>> +		pr_warn("%s: key %08x invalid\n",
>> +			__func__, key_serial(key));
>> +		up_read(&key->sem);
>> +		return -ENOKEY;
>>   	}
>> -	ret = nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
>> -	if (ret)
>> -		return ret;
>> -	transformed_len = nvme_auth_hmac_hash_len(key->hash);
>> -	key_data = kzalloc(transformed_len, GFP_KERNEL);
>> +	key_len = user_read(key, NULL, 0);
>> +	if (key_len <= 0) {
>> +		pr_warn("failed to get length from key %08x: error %ld\n",
>> +			key_serial(key), key_len);
>> +		up_read(&key->sem);
>> +		return key_len < 0 ? key_len : -ENOKEY;
>> +	}
>> +
>> +	key_data = kzalloc(key_len, GFP_KERNEL);
>>   	if (!key_data) {
>> -		memzero_explicit(&hmac, sizeof(hmac));
>> +		up_read(&key->sem);
>>   		return -ENOMEM;
>>   	}
>> +	ret = user_read(key, (char *)key_data, key_len);
>> +	key_hash = nvme_dhchap_psk_hash(key);
>> +	up_read(&key->sem);
> 
> [Severity: High]
> Can nvme_auth_transform_key() crash with a NULL pointer dereference if the
> key has been revoked?
> 
> nvme_dhchap_psk_key_type uses user_revoke(), which clears the key payload
> pointer to NULL while leaving key->state positive.  Because this check only
> tests key_is_negative(key) and does not call key_validate(key), revoking an
> active dhchap key (for example via keyctl revoke) causes user_read() to
> dereference the NULL payload on the next authentication or reconnect.
> 
Obviously. Dropped 'user_revoke()' as it'll interfere with the intended
key usage.

> Invalidated or expired keys also bypass rejection here, and
> nvme_dhchap_psk_hash() similarly dereferences user_key_payload_locked(key)
> without checking for NULL.  Validating the key (including key_validate(key)
> and key type) while holding key->sem before reading the payload would avoid
> both issues.
> 
> [ ... ]
> 
>> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
>> index 9f8f7d545d893..1a0ebb725d11a 100644
>> --- a/drivers/nvme/common/keyring.c
>> +++ b/drivers/nvme/common/keyring.c
>> @@ -166,6 +166,54 @@ key_serial_t nvme_tls_psk_default(struct key *keyring,
> 
> [ ... ]
> 
>> +struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
>> +{
>> +	struct key *key = ERR_PTR(-ENOKEY);
>> +#if IS_ENABLED(CONFIG_NVME_KEYTYPE_DHCHAP)
>> +	key_perm_t keyperm =
>> +		KEY_POS_SEARCH | KEY_POS_VIEW | KEY_POS_READ |
>> +		KEY_POS_WRITE | KEY_POS_LINK | KEY_POS_SETATTR |
>> +		KEY_USR_SEARCH | KEY_USR_VIEW | KEY_USR_READ;
> 
> [Severity: Medium]
> Should kernel-managed ephemeral dhchap keys be created with KEY_POS_WRITE,
> KEY_POS_SETATTR, and KEY_USR_SEARCH?
> 
> nvme_keyring_init() grants KEY_USR_LINK on .nvme to UID 0, so a UID 0
> process (even without CAP_SYS_ADMIN) can link .nvme into its process keyring
> to gain possessor permissions.  Unlike nvme_tls_psk_key_type,
> nvme_dhchap_psk_key_type implements .update and .revoke, allowing that
> process to overwrite or revoke a live controller's key in place via
> keyctl(KEYCTL_UPDATE/REVOKE), or invalidate it via KEY_USR_SEARCH,
> bypassing sysfs/configfs authentication state management.
> 
Indeed. Dropped 'KEY_POS_WRITE','KEY_POS_SETATTR', and 'KEY_USR_SEARCH'.

> [ ... ]
> 
>> +	keyref = key_create(make_key_ref(nvme_keyring, true),
>> +			    "dhchap", identity, data, data_len,
>> +			    keyperm, KEY_ALLOC_NOT_IN_QUOTA |
>> +			    KEY_ALLOC_BUILT_IN |
>> +			    KEY_ALLOC_BYPASS_RESTRICTION);
> 
> [Severity: Medium]
> Does linking every ephemeral dhchap key into the global nvme_keyring
> introduce lock contention and global GC overhead?
> 
> Nothing in the kernel searches nvme_keyring for these random-UUID keys, yet
> key_create() serializes on nvme_keyring->sem and teardown paths must call
> key_invalidate().  Each key_invalidate() schedules key_schedule_gc_links(),
> causing key_garbage_collector() to scan the entire global key_serial_tree,
> run keyring_gc() on every keyring in the kernel, and wait on
> synchronize_rcu(), degrading multi-controller connect/disconnect scalability.
> Creating ephemeral inline secrets as unlinked keys would avoid both the
> global write lock and the link-reaping GC passes.
> 
Indeed. I'll check if ephemeral keys will work here.

> [Severity: Low]
> Will storing unsearched dhchap keys in nvme_keyring also slow down NVMe-TCP
> TLS PSK lookups?
> 
> nvme_tls_psk_match_preparse() sets KEYRING_SEARCH_LOOKUP_ITERATE, so
> nvme_tls_psk_default() runs up to 8 linear assoc_array_iterate() scans over
> every entry in nvme_keyring, including all active dhchap keys, on each TLS
> connection setup.
> 
See above. Let's see if ephemeral keys work.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
>> index 295e0a9533c89..191ac33e57979 100644
>> --- a/drivers/nvme/host/auth.c
>> +++ b/drivers/nvme/host/auth.c
>> @@ -1032,19 +1032,31 @@ static void nvme_ctrl_auth_work(struct work_struct *work)
>>   int nvme_auth_init_ctrl(struct nvme_ctrl *ctrl)
>>   {
>>   	struct nvme_dhchap_queue_context *chap;
>> +	const char *secret;
>> +	size_t secret_len;
>>   	int i, ret;
>>   
>>   	mutex_init(&ctrl->dhchap_auth_mutex);
>>   	INIT_WORK(&ctrl->dhchap_auth_work, nvme_ctrl_auth_work);
>>   	if (!ctrl->opts)
>>   		return 0;
>> -	ret = nvme_auth_parse_key(ctrl->opts->dhchap_secret, &ctrl->host_key);
>> -	if (ret)
>> +	secret = ctrl->opts->dhchap_secret;
>> +	secret_len = secret ? strlen(secret) : 0;
>> +	ctrl->host_key = nvme_auth_extract_key(secret, secret_len);
>> +	if (IS_ERR(ctrl->host_key)) {
>> +		ret = PTR_ERR(ctrl->host_key);
>> +		ctrl->host_key = NULL;
>>   		return ret;
>> -	ret = nvme_auth_parse_key(ctrl->opts->dhchap_ctrl_secret,
>> -				  &ctrl->ctrl_key);
>> -	if (ret)
>> +	}
>> +
>> +	secret = ctrl->opts->dhchap_ctrl_secret;
>> +	secret_len = secret ? strlen(secret) : 0;
>> +	ctrl->ctrl_key = nvme_auth_extract_key(secret, secret_len);
>> +	if (IS_ERR(ctrl->ctrl_key)) {
>> +		ret = PTR_ERR(ctrl->ctrl_key);
>> +		ctrl->ctrl_key = NULL;
>>   		goto err_free_dhchap_secret;
>> +	}
>>   
>>   	if (!ctrl->opts->dhchap_secret && !ctrl->opts->dhchap_ctrl_secret)
>>   		return 0;
> 
> [Severity: High]
> Does nvme_auth_init_ctrl() now fail with -EINVAL whenever dhchap_secret or
> dhchap_ctrl_secret is NULL?
> 
> nvme_dhchap_psk_create() rejects a NULL or zero-length secret with
> ERR_PTR(-EINVAL), so calling nvme_auth_extract_key() unconditionally breaks
> all unauthenticated and unidirectional DH-HMAC-CHAP NVMe-oF connections when
> CONFIG_NVME_HOST_AUTH is enabled and makes the early return below
> unreachable.  Skipping nvme_auth_extract_key() when the corresponding secret
> is NULL preserves the previous behavior; although commit "nvme: parse dhchap
> keys during option parsing" later in this series rewrites this function and
> fixes the regression, leaving it here breaks git bisect.
> 
Yeah, allright. I'll fix it up.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
