Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828448;
	b=oBozyJ1PeyTKY3CSZv37nLwXpd4OUCAmcRGc3uU6VxFnAYlarLQP0BC7ImZVEvfvdgai
	 2E0LsICXEjLp1EwxAGHhQw2zlJItOULMDZDoIInTKpytlJR3+2+fYuBzzSSJiK+n7Y0Pk
	 X0MbIaUSvaKKx9puy4CYtdTld1SXJEAOHPs/akmcz9W3C4G9S5awSXRopt+ts7eZU3hGU
	 KhsI7aNh8dV5KgRlKxTqMWOy3U39AUQPsy6UZFUInGdbrGAfAtVErR3yJnazQxEHX+L1L
	 ZPMDaErCW/4p3f6y/z3KcFF9WGFfuVWugfCqsVTQ1R0Gv4Nta4u/8ZWh6XMjCRi2s/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828448;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=yDH36nP3mNrdmfjAGSMn15qh46HHBqPihSkbGI32MX8=;
	b=Qqazw80TqmP9luNLm1RrPbl1dN9k5j4FB2BtynIT7XmO8lUw4G1M6/phhtJ8hI5X+kkQ
	 MIp1/7LGsLqSJM4hL/ojlb7QPRxkF0xjFDLeJ8JquGEB2Qw64pDpnfnYRyrHyfQZifY04
	 RGHsMEQFoJpHteZUDGynRuwqaZviyHMTBaKmjDdqtID1T0RnT+TbPr7lRkci3A1rLfs85
	 ufux6nD/ff4zC4DOqFrgVl+eNUp/pq4k2oJ81kmTgxh1O3y2NXWISgPtIkDjS4psBUh1b
	 g0ZiQKnRA2UlM7ovDyEEOq2UROshSh8u8v8HXLpJgrTEYW9GCosE27WHx/RfgcY2l3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XPkVr3Ej;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=I2qhH8zI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JZWzwo3M;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=S5A42V89;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36C1606A32F
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 15:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=XPkVr3Ej;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=I2qhH8zI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JZWzwo3M;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=S5A42V89
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E7B781F7E5;
	Wed,  9 Dec 2026 15:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796828446; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yDH36nP3mNrdmfjAGSMn15qh46HHBqPihSkbGI32MX8=;
	b=XPkVr3EjfqEZ4IiM0L9Eqf0Vxyn5Z/MGIAY2TA4FOX+Uoqe0Hyvj2qfoidadOkK3Dz8ybL
	b8GBzbRgmtlN7CUoGMJG4hfFLgM4u49GHoQuCx9xBI//MSCc/PSYIE10Kbo+aZSl/PJUsF
	etHdAM3oWPDriRhg1tV3RnjS2/DlR0s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796828446;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yDH36nP3mNrdmfjAGSMn15qh46HHBqPihSkbGI32MX8=;
	b=I2qhH8zIUDq3nvkXXhJECL6c04sqNivHgW6m2r83WbLCcWWJOkj02vlcMXMMu4QGV8hSHS
	8fysRy5AAeFjGqDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=JZWzwo3M;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=S5A42V89
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796828444; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yDH36nP3mNrdmfjAGSMn15qh46HHBqPihSkbGI32MX8=;
	b=JZWzwo3Mw2x5eIWbgcotXWhUK0glcdZAyIAKwa89eJblBpQtZ0neZVW+221/u4N10Xts+O
	lvhbmUIUlRLePVBojK+HFYJQzfgdHS6u4p2fQyW51jeLZfjZjHNZ/iWV+F56sfxW5B7bL9
	blzs+SbucjszkUR0D9jnzjVRsUX29kE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796828444;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yDH36nP3mNrdmfjAGSMn15qh46HHBqPihSkbGI32MX8=;
	b=S5A42V89UbEnYoWcK5/u8C/tQgb0q7ZgsQmpljNUBRZbn07fUA4LwRAg1D+EcciytthRLx
	cJr1iqGgbDp5mdAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7AA74134AB;
	Wed,  9 Dec 2026 15:00:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2cF5FRxtGWvHYgAAD6G6ig
	(envelope-from <hare@suse.de>); Wed, 09 Dec 2026 15:00:44 +0000
Message-ID: <3c8f55ac-9d2e-4949-951b-e1acf5999d0b@suse.de>
Date: Wed, 9 Dec 2026 16:00:44 +0100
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
Subject: Re: [PATCH v8 13/15] nvme-fabrics: allow to pass in keyring by name
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-13-78b559207d47@kernel.org>
 <sashiko-outbox-256555@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-256555@kernel.org>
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
	RCPT_COUNT_TWELVE(0.00)[17];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.50
X-Spam-Level: 
X-Rspamd-Queue-Id: E7B781F7E5

On 12/8/26 1:58 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] nvme-fabrics: built-in fabrics calls modular
>    nvme_validate_keyring()
> - [Medium] nvme-fabrics: match_int() accepts trailing non-digits on
>    keyring=%s
> - [Medium] nvme-fabrics: request_key() cannot resolve built-in .nvme
>    keyring by name
> - [Medium] nvme-fabrics: opt_tokens replaces keyring=%d and drops
>    NVME_TCP_TLS guard
> - [Medium] nvme-keyring: nvme_validate_keyring() omits key_is_positive()
>    check
> - [Low] nvme-fabrics: nvmf_parse_options() masks request_key() errors as
>    -EINVAL
> --
> 
> commit 9d5ffedd9f699454bee5d76e4d3ecc45a98bec36
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme-fabrics: allow to pass in keyring by name
> 
> This commit adds nvme_validate_keyring() and updates nvmf_parse_options() to
> accept a keyring name via request_key() in addition to a numeric serial,
> moving NVMF_OPT_KEYRING from CONFIG_NVME_TCP_TLS to CONFIG_NVME_KEYRING.
> 
>> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
>> index 7b6d6bb0c18e9..e1d55eec5107e 100644
>> --- a/drivers/nvme/common/keyring.c
>> +++ b/drivers/nvme/common/keyring.c
>> @@ -216,6 +216,21 @@ struct key *nvme_dhchap_psk_create(const char *data, size_t data_len)
>>   }
>>   EXPORT_SYMBOL_GPL(nvme_dhchap_psk_create);
>>   
>> +int nvme_validate_keyring(struct key *key)
>> +{
>> +	int ret;
>> +
>> +	if (!key)
>> +		return -ENOKEY;
>> +	down_read(&key->sem);
>> +	ret = key_validate(key);
>> +	if (!ret && key->type != &key_type_keyring)
>> +		ret = -EKEYREJECTED;
>> +	up_read(&key->sem);
>> +	return ret;
>> +}
>> +EXPORT_SYMBOL_GPL(nvme_validate_keyring);
> 
> [Severity: Medium]
> Can nvme_validate_keyring() accept a KEY_IS_UNINSTANTIATED keyring?
> 
> nvmf_parse_keyring() calls key_lookup() directly rather than
> lookup_user_key(), and key_validate() only checks flags and expiry without
> verifying key_is_positive(key).  Because key_alloc() publishes the keyring
> in key_serial_tree before keyring_instantiate() runs, a concurrent caller
> can store an uninstantiated keyring in opts->keyring:
> 
> CPU0                              CPU1
> keyring_alloc() / sys_add_key()
>    key_alloc()
>    key_alloc_serial()
>                                    nvmf_parse_keyring()
>                                      key_lookup()
>                                      nvme_validate_keyring()
>                                    nvme_tls_psk_refresh()
>                                      key_create_or_update()
>    keyring_instantiate()
>      assoc_array_init()  <-- races and overwrites keyring->keys.root
> 
> If instantiation instead fails, key_gc_unused_keys() skips
> keyring_destroy() for non-positive keys, permanently leaking the inserted
> assoc_array nodes and linked PSK keys.  Checking key_is_positive(key) here
> would prevent both outcomes.
> 
Fixed with the next version.

>> diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
>> index 0dd7e5fd0711e..a7023c429718b 100644
>> --- a/drivers/nvme/host/fabrics.c
>> +++ b/drivers/nvme/host/fabrics.c
>> @@ -684,6 +684,24 @@ static struct key *nvmf_parse_key(int key_id)
>>   	return key;
>>   }
>>   
>> +#if IS_ENABLED(CONFIG_NVME_KEYRING)
>> +static struct key *nvmf_parse_keyring(int keyring_id)
>> +{
>> +	struct key *key;
>> +	int ret;
>> +
>> +	key = key_lookup(keyring_id);
>> +	if (IS_ERR(key))
>> +		return ERR_CAST(key);
>> +	ret = nvme_validate_keyring(key);
>> +	if (ret) {
>> +		key_put(key);
>> +		return ERR_PTR(ret);
>> +	}
>> +	return key;
>> +}
>> +#endif
> 
> [Severity: High]
> Will vmlinux fail to link when CONFIG_NVME_FABRICS=y and
> CONFIG_NVME_KEYRING=m?
> 
> NVME_FABRICS only selects NVME_KEYRING if NVME_TCP_TLS is enabled.  With
> CONFIG_NVME_FABRICS=y, CONFIG_NVME_TCP_TLS=n, CONFIG_NVME_TARGET=m, and
> CONFIG_NVME_TARGET_AUTH=y, Kconfig sets CONFIG_NVME_KEYRING=m while
> IS_ENABLED(CONFIG_NVME_KEYRING) evaluates to true in both fabrics.c and
> include/linux/nvme-keyring.h, leaving built-in fabrics.o with an undefined
> reference to modular nvme_validate_keyring().
> 
> Using IS_REACHABLE(CONFIG_NVME_KEYRING) or selecting NVME_KEYRING from
> NVME_FABRICS in Kconfig avoids the link failure.
> 
Fixed with the next version.

>> @@ -705,8 +723,10 @@ static const match_table_t opt_tokens = {
>>   	{ NVMF_OPT_NR_WRITE_QUEUES,	"nr_write_queues=%d"	},
>>   	{ NVMF_OPT_NR_POLL_QUEUES,	"nr_poll_queues=%d"	},
>>   	{ NVMF_OPT_TOS,			"tos=%d"		},
>> +#if IS_ENABLED(CONFIG_NVME_KEYRING)
>> +	{ NVMF_OPT_KEYRING,		"keyring=%s"		},
>> +#endif
>>   #ifdef CONFIG_NVME_TCP_TLS
>> -	{ NVMF_OPT_KEYRING,		"keyring=%d"		},
>>   	{ NVMF_OPT_TLS_KEY,		"tls_key=%d"		},
>>   #endif
> 
> [Severity: Medium]
> Does replacing "keyring=%d" with "keyring=%s" break userspace option
> discovery on /dev/nvme-fabrics?
> 
> __nvmf_concat_opt_tokens() emits each opt_tokens pattern verbatim, so
> tools checking /dev/nvme-fabrics for "keyring=%d" will no longer match
> even though integer serial numbers are still accepted.
> 
Userspace will be fixed up.

> In addition, moving NVMF_OPT_KEYRING out of CONFIG_NVME_TCP_TLS advertises
> "keyring=%s" when CONFIG_NVME_TCP_TLS=n even though every consumer of
> ctrl->opts->keyring still requires CONFIG_NVME_TCP_TLS (DH-HMAC-CHAP
> hardcodes nvme_keyring_id()).  Because nvme_tcp_transport.allowed_opts
> unconditionally includes NVMF_OPT_KEYRING while NVMF_ALLOWED_OPTS omits
> it, TCP silently accepts and ignores keyring= when TLS is disabled while
> other transports reject it.
> 
Kconfig selection has been fixed with updates to a previous patch.

>> @@ -1001,17 +1021,28 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
>>   			opts->tos = token;
>>   			break;
>>   		case NVMF_OPT_KEYRING:
>> -			if (match_int(args, &key_id) || key_id <= 0) {
>> -				ret = -EINVAL;
>> +#if IS_ENABLED(CONFIG_NVME_KEYRING)
>> +			p = match_strdup(args);
>> +			if (!p) {
>> +				ret = -ENOMEM;
>>   				goto out;
>>   			}
>> -			key = nvmf_parse_key(key_id);
>> +			key = request_key(&key_type_keyring, p, NULL);
> 
> [Severity: Medium]
> Can request_key() resolve the built-in ".nvme" keyring by name?
> 
> nvme_keyring_init() creates ".nvme" with a NULL destination keyring, and
> keyring_publish_name() skips names starting with '.', so it is not linked
> into any process or session keyring searched by request_key().  Passing
> keyring=.nvme (the exact name reported by tls_keyring_show() in sysfs),
> or a custom keyring linked only into ".nvme", fails unless userspace first
> links it into its session keyring by serial number.
> 
Hmm. I'll have think on whether we should keep this patch, or maybe 
removing it altogether.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
